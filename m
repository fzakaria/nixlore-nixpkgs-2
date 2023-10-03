From: "koralowiec" <koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-neat: init at 2.0.3
Date: Tue, 03 Oct 2023 14:52:35 +0000
Message-ID: <258395.rc1344252615@nixpkgs.nixlore.dev>
In-Reply-To: <258395.rc1343066559@nixpkgs.nixlore.dev>
References: <258395@nixpkgs.nixlore.dev> <258395.rc1343066559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258395#discussion_r1344252615
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33395,6 +33395,8 @@ with pkgs;
>  
>    kubectl-ktop = callPackage ../applications/networking/cluster/kubectl-ktop { };
>  
> +  kubectl-neat = callPackage ../applications/networking/cluster/kubectl-neat { };

:heavy_check_mark: Moved the package. 

Could provide me more context on this change though? Why new packages shouldn't be added to [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/pull/258395/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22) anymore?
