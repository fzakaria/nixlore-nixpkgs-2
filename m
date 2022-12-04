From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.puffer: init at unstable-2021-05-21
Date: Sun, 04 Dec 2022 00:55:08 +0000
Message-ID: <164764.rc1038890783@nixpkgs.nixlore.dev>
In-Reply-To: <164764.rc1038752952@nixpkgs.nixlore.dev>
References: <164764@nixpkgs.nixlore.dev> <164764.rc1038752952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164764#discussion_r1038890783
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/puffer.nix b/pkgs/shells/fish/plugins/puffer.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "puffer";
> +  version = "unstable-2021-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "nickeb96";
> +    repo = "puffer-fish";
> +    rev = "df333fff5130ef8bf153c9bafbf0661534f81d9c";
> +    sha256 = "sha256-VtFrRzI476Hkutwwgkkc9hoiCma6Xyknm7xHeghrLxo=";

yep, it will continue to still work, but it is suggested that we mention it during reviews: https://discourse.nixos.org/t/20493

the rfc is just about enforcing it.
