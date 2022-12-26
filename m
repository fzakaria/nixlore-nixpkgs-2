From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 03:44:47 +0000
Message-ID: <206720.rc1057048510@nixpkgs.nixlore.dev>
In-Reply-To: <206720.rc1057035266@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.rc1057035266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057048510
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "osv-scanner";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AftJS8IdKc1oDJfDTB/HMLHu7EAVnPGPR61SOlTnC2E=";

I can find a better link if you would like, but basically to allow us to swap out sha256 for the next generation hash, and better align with upstream syntax:
https://discourse.nixos.org/t/is-it-ok-to-ask-for-hash-attribute-and-sri-hash-when-reviewing-prs-that-update-packages/20493

it is not required, just suggested; if you prefer, feel free to leave it as `sha256`, but it will likely change eventually.
