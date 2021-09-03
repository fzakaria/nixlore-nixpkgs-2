From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.martian: init 1.4
Date: Fri, 03 Sep 2021 23:37:37 +0000
Message-ID: <136516.rc702200014@nixpkgs.nixlore.dev>
In-Reply-To: <136516.rc702198987@nixpkgs.nixlore.dev>
References: <136516@nixpkgs.nixlore.dev> <136516.rc702198987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516#discussion_r702200014
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/martian/default.nix b/pkgs/development/python-modules/martian/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tox
> +    coverage
> +    zope_testrunner
> +  ];
> +  checkPhase = ''
> +    tox
> +  '';
> +  doCheck = false;

Thanks for clarifying how I should be testing with `zope.testrunner`. I'm not a Python programmer. So I'm trying my best here. I can remove the `checkPhase`.
