From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Fri, 08 Jul 2022 15:56:02 +0000
Message-ID: <180348.rc916949487@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916949487
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ocs-url";
> +  version = "3.1.0";
> +
> +  meta.description = "Open Collaboration System for use with DE store websites";
> +  meta.license = lib.licenses.gpl3Only;
> +  meta.maintainers = [ lib.maintainers.SohamG ];
> +  meta.platforms = lib.platforms.linux;

It is customary to move `meta = {}` declaration to the end of file.
