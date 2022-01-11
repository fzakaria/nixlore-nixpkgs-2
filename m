From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 11 Jan 2022 00:19:49 +0000
Message-ID: <147986.rc781670976@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc781325797@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc781325797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r781670976
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -245,6 +262,8 @@ buildStdenv.mkDerivation ({
>      export BUILD_OFFICIAL=1
>    '');
>  
> +  configurePlatforms = [ ];

https://github.com/NixOS/nixpkgs/blob/640239d7d6414d98c0ab286d76d6bd8962df938b/pkgs/applications/networking/browsers/firefox/common.nix#L285
