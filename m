From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-neat: init at 2.0.3
Date: Tue, 03 Oct 2023 14:56:05 +0000
Message-ID: <258395.rc1344258069@nixpkgs.nixlore.dev>
In-Reply-To: <258395.rc1343066559@nixpkgs.nixlore.dev>
References: <258395@nixpkgs.nixlore.dev> <258395.rc1343066559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258395#discussion_r1344258069
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33395,6 +33395,8 @@ with pkgs;
>  
>    kubectl-ktop = callPackage ../applications/networking/cluster/kubectl-ktop { };
>  
> +  kubectl-neat = callPackage ../applications/networking/cluster/kubectl-neat { };

Basically the first line of [pkgs/by-name/README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories). More details in [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md).
