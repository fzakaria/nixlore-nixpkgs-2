From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm-dashboard: init at 1.3.1
Date: Sun, 14 May 2023 17:08:18 +0000
Message-ID: <231299.rc1193180131@nixpkgs.nixlore.dev>
In-Reply-To: <231299.patch.742def18cf9a@nixpkgs.nixlore.dev>
References: <231299@nixpkgs.nixlore.dev> <231299.patch.742def18cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231299#discussion_r1193180131
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm-dashboard/default.nix b/pkgs/applications/networking/cluster/helm-dashboard/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-D9da40+DbU1EMdR/a4ahLtqlzwPdcHOiAJtPjKZ2Ehc=";
> +  };
> +
> +  vendorHash = "sha256-LJVL20CsDxaAJ/qS+2P7Pv/jhyRO6WAmhGLCR9CmQKE=";
> +
> +  doCheck = false;

Add a comment explaining why you had to disable the tests.
