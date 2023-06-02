From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Fri, 02 Jun 2023 08:38:36 +0000
Message-ID: <235454.rc1214092795@nixpkgs.nixlore.dev>
In-Reply-To: <235454.r1456913477@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.r1456913477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1214092795
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/vera/epitech.nix b/pkgs/development/tools/analysis/vera/epitech.nix
> @@ -0,0 +1,33 @@
> [...]
> +    })
> +    tcl
> +  ];
> +
> +  meta = {
> +    mainProgram = "vera++";
> +    description = "A fork of vera using python3.10";
> +    homepage = "https://github.com/Epitech/banana-vera";

```suggestion
    homepage = "https://github.com/Epitech/banana-vera";
    license = [ lib.licenses.boost ];
    maintainers = with lib.maintainers; [ sigmanificient ];
```
