From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 13:31:22 +0000
Message-ID: <238777.rc1237009173@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237009173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    mkdir -p $out/addon/linux_esdm_es
> +    cp -r ../addon/linux_esdm_es/*.patch $out/addon/linux_esdm_es/
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.chronox.de/esdm.html";
> +    description = "Entropy Source and DRNG Manager in user space";
> +    license = [ lib.licenses.gpl2Only lib.licenses.bsd3 ];

```suggestion
    license = with lib.licenses; [ gpl2Only bsd3 ];
```
