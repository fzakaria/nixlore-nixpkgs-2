From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geekbench: 5.4.6 -> 6.0.1
Date: Fri, 10 Mar 2023 18:23:27 +0000
Message-ID: <220517.rc1132728684@nixpkgs.nixlore.dev>
In-Reply-To: <220517.rc1132701546@nixpkgs.nixlore.dev>
References: <220517@nixpkgs.nixlore.dev> <220517.rc1132701546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220517#discussion_r1132728684
X-GitHub-Login: thiagokokada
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

In this case, it is better to add aliases for the old names and fix the issue once for all.
