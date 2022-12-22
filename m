From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 16:20:48 +0000
Message-ID: <207187.rc1055628282@nixpkgs.nixlore.dev>
In-Reply-To: <207187.patch.82bc82d67d17@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.patch.82bc82d67d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055628282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -29,6 +43,17 @@ with lib;
>        '';
>      };
>  
> +    _module.assertAndWarn = mkOption {

```suggestion
    assertAndWarn = mkOption {
```

The `_module` namespace should be reserved for module-internal options
