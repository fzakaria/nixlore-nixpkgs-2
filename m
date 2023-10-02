From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-neat: init at 2.0.3
Date: Mon, 02 Oct 2023 19:19:52 +0000
Message-ID: <258395.rc1343066559@nixpkgs.nixlore.dev>
In-Reply-To: <258395@nixpkgs.nixlore.dev>
References: <258395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258395#discussion_r1343066559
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

Please move the package to `pkgs/by-name/ku/kubectl-neat/package.nix` and simply drop this line.
