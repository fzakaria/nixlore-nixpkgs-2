From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Mon, 19 Oct 2020 02:07:24 +0000
Message-ID: <101045.rc507353032@nixpkgs.nixlore.dev>
In-Reply-To: <101045.rc507325498@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.rc507325498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r507353032
X-GitHub-Login: mweinelt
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

Yeah, I've seen those and couldn't immediately repro them in a python shell. I'll take another stab tomorrow.
