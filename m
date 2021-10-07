From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Thu, 07 Oct 2021 21:44:10 +0000
Message-ID: <140470.rc724554932@nixpkgs.nixlore.dev>
In-Reply-To: <140470.rc721408165@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev> <140470.rc721408165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#discussion_r724554932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> -  nativeBuildInputs = [ asciidoctor cmake wrapQtAppsHook qttools pkg-config ];
> +  nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];

https://github.com/NixOS/nixpkgs/blob/76e0a0038cc6470834b0a049b000594bc97b80b5/pkgs/applications/graphics/tev/default.nix#L34
