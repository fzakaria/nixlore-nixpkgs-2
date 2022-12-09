From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Fri, 09 Dec 2022 18:36:57 +0000
Message-ID: <205214.rc1044731019@nixpkgs.nixlore.dev>
In-Reply-To: <205214.rc1044242000@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev> <205214.rc1044242000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#discussion_r1044731019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -1,63 +1,51 @@
> [...]
> +    url = "https://springrts.com/dl/buildbot/default/master/${version}/source/spring_${version}_src.tar.gz";
> +    sha256 = "sha256-mSA4ioIv68NMEB72lYnwDb1QOuWr1VHwu4+grAoHlV0=";
>    };
>  
> -  # The cmake included module correcly finds nix's glew, however
> -  # it has to be the bundled FindGLEW for headless or dedicated builds
>    prePatch = ''
> +    patchShebangs .

And they are all over the place and not just in one or two directories?
