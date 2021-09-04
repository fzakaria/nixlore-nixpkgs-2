From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.martian: init 1.4
Date: Sat, 04 Sep 2021 00:05:08 +0000
Message-ID: <136516.rc702204676@nixpkgs.nixlore.dev>
In-Reply-To: <136516.rc702198987@nixpkgs.nixlore.dev>
References: <136516@nixpkgs.nixlore.dev> <136516.rc702198987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516#discussion_r702204676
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

Can I just comment the checkPhase + checkInputs as it is? I find it valid in case of someone making an attempt of fixing it. It offers a reasonable scaffold for someone that knows fixing it. And I can have feedback from it as well, as you just provided me.

My preference would be to comment instead of remove.
