From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 03:51:09 +0000
Message-ID: <206720.rc1057049720@nixpkgs.nixlore.dev>
In-Reply-To: <206720.rc1057035266@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.rc1057035266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057049720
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

yeah, there is a lot of institutional knowledge packed into the recesses of this repository
