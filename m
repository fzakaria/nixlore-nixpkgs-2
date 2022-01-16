From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Sun, 16 Jan 2022 21:36:43 +0000
Message-ID: <147986.rc785500867@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc781325797@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc781325797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r785500867
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -245,6 +262,8 @@ buildStdenv.mkDerivation ({
>      export BUILD_OFFICIAL=1
>    '');
>  
> +  configurePlatforms = [ ];

Should add a comment to explain, otherwise it'll end up being removed by accident, see https://github.com/NixOS/nixpkgs/pull/152715
