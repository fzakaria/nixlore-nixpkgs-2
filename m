From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Tue, 17 Jan 2023 20:29:15 +0000
Message-ID: <210686.rc1072772794@nixpkgs.nixlore.dev>
In-Reply-To: <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1072772794
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,36 @@ let
> [...]
>              ::: {.note}
>              These plugins need to be packaged before use, see example.
>              :::
>            '';
>            example = literalExpression ''
> -            let
> -              # Wordpress plugin 'embed-pdf-viewer' installation example
> -              embedPdfViewerPlugin = pkgs.stdenv.mkDerivation {

Is it good to remove the example on manually packaging and using plugins/themes? Right now it is only unofficially covered in the NixOS Wiki. Maybe we should add a note to the NixOS manual on how to package plugins and themes in the repository or how to manually package and use them in the Wordpress module?
This could be done in a separate PR tough
