From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 09:14:58 +0000
Message-ID: <258863.rc1347076084@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346415497@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346415497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347076084
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -1,15 +1,59 @@
> [...]
> +, spfft
>  , enableElpa ? false
>  , elpa
> -} :
> +, gpuBackend ? "none"
> +, cudaPackages
> +, gpuVersion ? "Mi100"
> +, gpuArch ? "gfx908"

Then maybe add comment in the code here.
