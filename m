From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geekbench: 5.4.6 -> 6.0.1
Date: Fri, 10 Mar 2023 18:02:41 +0000
Message-ID: <220517.rc1132701546@nixpkgs.nixlore.dev>
In-Reply-To: <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
References: <220517@nixpkgs.nixlore.dev> <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220517#discussion_r1132701546
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4840,8 +4840,9 @@ with pkgs;
>    };
>  
>    geekbench4 = callPackage ../tools/misc/geekbench/4.nix { };
> -  geekbench5 = callPackage ../tools/misc/geekbench { };
> -  geekbench = geekbench5;
> +  geekbench5 = callPackage ../tools/misc/geekbench/5.nix { };
> +  geekbench_6 = callPackage ../tools/misc/geekbench/6.nix { };

Note: At top-level, package name and version should be split by an underscore _. I'm not changing previous packages because I don't want to affect any use legacy usage. This will naturally be sorted out when these legacy packages are removed. So no need to bother about this.
