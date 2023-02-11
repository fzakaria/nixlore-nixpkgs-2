From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Sat, 11 Feb 2023 14:21:44 +0000
Message-ID: <215482.rc1103634330@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1103631313@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1103631313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1103634330
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,21 @@
> [...]
> +    inherit (pkgs)
> +      k3s
> +      k3s_1_23
> +      k3s_1_24
> +      k3s_1_25
> +      k3s_1_26
> +      ;
> +  };

Now I wonder if from performance POV this is a bad idea. =/

* How often does it get evaluated? (wondering)
