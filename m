From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-example: init at 1.0.1
Date: Mon, 18 Jan 2021 14:41:39 +0000
Message-ID: <99348.rc559612739@nixpkgs.nixlore.dev>
In-Reply-To: <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
References: <99348@nixpkgs.nixlore.dev> <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99348#discussion_r559612739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-example/default.nix b/pkgs/applications/networking/cluster/kubectl-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "seredot";
> +    repo = "${pname}";
> +    sha256 = "18vp53cda93qjssxygwqp55yc80a93781839gf3138awngf731yq";
> +  };
> +
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  doCheck = false;

Please add a comment why you disabled tests.
