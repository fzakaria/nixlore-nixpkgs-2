From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:12:58 +0000
Message-ID: <98734.rc495500662@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495500662
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
> @@ -1,24 +1,28 @@
> [...]
>  , fetchFromGitHub
> -, cherrypy
> +, appdirs
> +, beaker
> +, bleach
>  , bottle
> -, lockfile
> +, cherrypy

It appears that 0bin no longer depends on cherrypy:

https://github.com/Tygs/0bin/blob/v1.0.5/setup.cfg#L15-L22

I believe this can be removed
