From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hackgen-font: init at 2.7.1
Date: Sat, 22 Oct 2022 04:04:26 +0000
Message-ID: <196848.rc1002324928@nixpkgs.nixlore.dev>
In-Reply-To: <196848.patch.ecd50e8b86d5@nixpkgs.nixlore.dev>
References: <196848@nixpkgs.nixlore.dev> <196848.patch.ecd50e8b86d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196848#discussion_r1002324928
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/hackgen/nerdfont.nix b/pkgs/data/fonts/hackgen/nerdfont.nix
> @@ -0,0 +1,25 @@
> [...]
> +      shopt -s extglob dotglob
> +      rm -rf $out/!(share)
> +      shopt -u extglob dotglob
> +    '';
> +    sha256 = "sha256-9sylGr37kKIGWgThZFqL2y6oI3t2z4kbXYk5DBMIb/g=";
> +
> +    meta = with lib; {
> +      description = "composite font of Hack and GenJyuu-Gothic";

Please provide some additional info; why this font differs?
