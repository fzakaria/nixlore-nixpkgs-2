From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Fri, 27 Nov 2020 09:11:45 +0000
Message-ID: <101045.rc531470485@nixpkgs.nixlore.dev>
In-Reply-To: <101045.rc507325498@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.rc507325498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r531470485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -6,24 +6,16 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "fe2928d3f532ed32b39c32a482b54136fe766d19936afc96c8f00645f9da1a06";
> +    sha256 = "19f5j5mxp7ff0vp33s32qbpdi65iiwha0bj641gl70pdwnm97gc0";
>    };
>  
>    # error: invalid command 'test'
>    doCheck = false;

Can you please add back a comment why those tests are disabled?
