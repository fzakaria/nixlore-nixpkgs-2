From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: init at 1.23.0
Date: Wed, 07 Apr 2021 19:55:05 +0000
Message-ID: <118694.rc609023122@nixpkgs.nixlore.dev>
In-Reply-To: <118694.rc608224969@nixpkgs.nixlore.dev>
References: <118694@nixpkgs.nixlore.dev> <118694.rc608224969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118694#discussion_r609023122
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23830,7 +23830,11 @@ in
>  
>    kubeless = callPackage ../applications/networking/cluster/kubeless { };
>  
> -  kubelogin = callPackage ../applications/networking/cluster/kubelogin { };
> +  kubelogin = kubelogin-azure;
> +
> +  kubelogin-azure = callPackage ../applications/networking/cluster/kubelogin { };

done.
