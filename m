From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 07:50:02 +0000
Message-ID: <251015.rc1309838271@nixpkgs.nixlore.dev>
In-Reply-To: <251015.r1602089626@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.r1602089626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1309838271
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  sourceRoot = "source/Quark";
> +
> +  patches = [
> +    ./make-deterministic.patch
> +    ./remove-pom-jfx.patch
> +    ./put-config-in-home.patch

I think `put-config-in-home` patch should be explicitly upstreamed than having a feature change put into nixpkgs, unless i am mistaken.
