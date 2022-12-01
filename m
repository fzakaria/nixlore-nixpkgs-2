From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Thu, 01 Dec 2022 17:57:05 +0000
Message-ID: <203956.rc1037414404@nixpkgs.nixlore.dev>
In-Reply-To: <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev> <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#discussion_r1037414404
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -223,6 +223,16 @@ in
> [...]
>      };
>  
> +    system.forbiddenDependenciesRegex = mkOption {
> +      default = "";
> +      example = "-dev$";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        An extended regular expression that matches store paths that

```suggestion
        A POSIX Extended Regular Expression that matches store paths that
```
