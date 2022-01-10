From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Mon, 10 Jan 2022 16:03:51 +0000
Message-ID: <147986.rc781325797@nixpkgs.nixlore.dev>
In-Reply-To: <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r781325797
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -245,6 +262,8 @@ buildStdenv.mkDerivation ({
>      export BUILD_OFFICIAL=1
>    '');
>  
> +  configurePlatforms = [ ];

Why is this needed?
