From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 01:22:31 +0000
Message-ID: <163400.rc867573775@nixpkgs.nixlore.dev>
In-Reply-To: <163400.rc867555620@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.rc867555620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867573775
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32574,6 +32574,10 @@ with pkgs;
>      trilinos = trilinos-mpi;
>    };
>  
> +  ### SCIENCE / ENGINEERING

that's actually already in the repo, just rebased. I think engineering is a major category for science and my plan is to add the many software listed in https://github.com/NixOS/nixpkgs/issues/164019 in there. Couldn't some minor subcategories in science like `### SCIENCE/BENCHMARK` and  `### SCIENCE/PROGRAMMING` be moved instead?
