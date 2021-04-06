From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: init at 1.23.0
Date: Tue, 06 Apr 2021 22:41:47 +0000
Message-ID: <118694.rc608225343@nixpkgs.nixlore.dev>
In-Reply-To: <118694.patch.f7592006ca1d@nixpkgs.nixlore.dev>
References: <118694@nixpkgs.nixlore.dev> <118694.patch.f7592006ca1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118694#discussion_r608225343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix b/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  subPackages = ["."];
> +
> +  vendorSha256 = "1dvrk6z6k66wawgb50n8hbgdd8fly399mlbgnvxi671vfi7lkz09";
> +
> +  postInstall = ''
> +    ln -s $out/bin/kubelogin $out/bin/kubectl-oidc_login

Does this conflict with the other kubelogin?
