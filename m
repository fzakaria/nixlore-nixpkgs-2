From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] as-tree: init at 0.12.0
Date: Sat, 15 Aug 2020 06:11:15 +0000
Message-ID: <94074.rc470943711@nixpkgs.nixlore.dev>
In-Reply-To: <94074.patch.bcb92f53d59b@nixpkgs.nixlore.dev>
References: <94074@nixpkgs.nixlore.dev> <94074.patch.bcb92f53d59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94074#discussion_r470943711
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/as-tree/default.nix b/pkgs/tools/misc/as-tree/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c0g32pkyhyvqpgvzlw9244c80npq6s8mxy3may7q4qyd7hi3dz5";
> +  };
> +
> +  cargoSha256 = "0g3x76l251g82jrd194whdsfxzlg45bhr1y6bjjfc79viz9mrr87";
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  verifyCargoDeps = true;

```suggestion
```
Someone pointed out to me today that `verifyCargoDeps` [has been removed](https://github.com/NixOS/nixpkgs/issues/79975).
