From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sat, 04 Sep 2021 00:25:58 +0000
Message-ID: <136103.rc702207664@nixpkgs.nixlore.dev>
In-Reply-To: <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r702207664
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      build2 is a hierarchy of tools consisting of a general-purpose
> +      build system, package manager (for package consumption), and
> +      project manager (for project development). It is primarily aimed
> +      at C/C++ projects as well as mixed-language projects involving
> +      one of these languages (see bash and rust modules, for example).
> +    '';
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ hiro98 ];

```suggestion
    maintainers = with maintainers; [ hiro98 r-burns ];
```
😃
