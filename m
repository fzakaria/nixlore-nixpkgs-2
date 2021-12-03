From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-tree: init at 0.4.1
Date: Fri, 03 Dec 2021 16:46:27 +0000
Message-ID: <148453.rc762091901@nixpkgs.nixlore.dev>
In-Reply-To: <148453.rc762089801@nixpkgs.nixlore.dev>
References: <148453@nixpkgs.nixlore.dev> <148453.rc762089801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148453#discussion_r762091901
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-tree/default.nix b/pkgs/applications/networking/cluster/kubectl-tree/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-5+INUr7ewSJrFwdhDgdrRu+xDB3FkWRjWbbVJO8cgkc=";
> +  };
> +
> +  vendorSha256 = "sha256-/GLzIoFHXpTmY2601zA83tB2V2XS0rWy1bEDQ6P6D8k=";
> +
> +  meta = with lib; {
> +    description = "kubectl plugin to browse Kubernetes object hierarchies as a tree christmas_tree (star the repo if you are using) ";

Thanks!
