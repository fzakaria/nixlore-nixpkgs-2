From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Wed, 07 Jun 2023 14:19:37 +0000
Message-ID: <218239.rc1221685442@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1221685442
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    src = fetchurl {
> +      url = "mirror://sourceforge.net/projects/tcllib/files/BWidget/${ver}/${tgz}";
> +      sha256 = "sha256-dtj0IoDnFgJCGG0SQ3lJgw6r1QCabBT059ug9mFAOoE=";
> +    };
> +  };
> +
> +in
> +

Please avoid those 2 empty lines here.
