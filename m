From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fdt: init at 0.3.2
Date: Sat, 03 Dec 2022 08:08:41 +0000
Message-ID: <156885.rc1038747459@nixpkgs.nixlore.dev>
In-Reply-To: <156885.patch.900949c48fd0@nixpkgs.nixlore.dev>
References: <156885@nixpkgs.nixlore.dev> <156885.patch.900949c48fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156885#discussion_r1038747459
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdt/default.nix b/pkgs/development/python-modules/fdt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "c16ad9558497412b57118724f945f4043dbd5014ce55c238963b0ff47ea0de34";
> +  };
> +
> +  meta = with lib; {
> +    description = "Flattened Device Tree Python Module";
> +    homepage = "https://github.com/molejar/pyFDT";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.tilcreator ];

nit
```suggestion
    maintainers = with maintainers; [ tilcreator ];
```
