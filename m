From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eztrace: 1-1-7 -> 1.1-11, fix build, switch to fetchFromGitLab, refactor
Date: Fri, 05 Nov 2021 00:36:33 +0000
Message-ID: <144645.rc743317162@nixpkgs.nixlore.dev>
In-Reply-To: <144645.rc743251070@nixpkgs.nixlore.dev>
References: <144645@nixpkgs.nixlore.dev> <144645.rc743251070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144645#discussion_r743317162
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/EZTrace/default.nix b/pkgs/development/tools/profiling/EZTrace/default.nix
> @@ -1,31 +1,33 @@
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Tool that aims at generating automatically execution trace from HPC programs";
> -    license = lib.licenses.cecill-b;
> -    maintainers = with lib.maintainers; [ ];
> +    license = licenses.cecill-b;
> +    maintainers = with maintainers; [ ];

If you're interested, yeah, I think it would be good to add yourself as maintainer.
