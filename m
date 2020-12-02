From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Wed, 02 Dec 2020 14:06:13 +0000
Message-ID: <104401.c737250720@nixpkgs.nixlore.dev>
In-Reply-To: <104401@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#issuecomment-737250720
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm saying there's two ways of using this library/program

1. By [using it as a dependency](https://staticjinja.readthedocs.io/en/latest/user/advanced.html) in a python environment.
2. By just using [the command line tool](https://staticjinja.readthedocs.io/en/latest/user/quickstart.html#rendering-templates) (`staticjinja build`), like in most site generators. This might as well be in a larger python project, but in this case staticjinja is treated only as an executable, not as a library. (this is the only way I personally used this project)

Having the executable at the top level facilitates the second, simpler, way

edit: to be clear, in (2), one does not write python code to generate the site, but only jinja templates, which afaik can't import python code by themselves
