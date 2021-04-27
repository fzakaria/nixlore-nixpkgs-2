From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 20:58:18 +0000
Message-ID: <120909.rc621595557@nixpkgs.nixlore.dev>
In-Reply-To: <120909.rc621502327@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.rc621502327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r621595557
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
> @@ -24,7 +26,7 @@ buildPythonPackage rec {
>      which = "${which}/bin/which";
>    })];
>  
> -  propagatedBuildInputs = [ curtsies greenlet pygments requests urwid ];
> +  propagatedBuildInputs = [ curtsies greenlet pygments requests urwid pyxdg ];

Done
