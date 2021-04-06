From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: init at 1.23.0
Date: Tue, 06 Apr 2021 22:40:46 +0000
Message-ID: <118694.rc608224969@nixpkgs.nixlore.dev>
In-Reply-To: <118694.patch.f7592006ca1d@nixpkgs.nixlore.dev>
References: <118694@nixpkgs.nixlore.dev> <118694.patch.f7592006ca1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118694#discussion_r608224969
X-GitHub-Login: SuperSandro2000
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

Please put this into a separate commit.
