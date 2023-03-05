From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Sun, 05 Mar 2023 23:41:06 +0000
Message-ID: <195511.rc1125757476@nixpkgs.nixlore.dev>
In-Reply-To: <195511.rc1125753118@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.rc1125753118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r1125757476
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -306,6 +313,21 @@ in
> [...]
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to include the build closure of the whole system in
> +        its runtime closure.  This can be useful for making changes
> +        fully offline, as it results in all sources and patches
> +        required to build the system being included.
> +
> +        Note that this increases closure size drastically: a minimal

```suggestion
        Note that this increases the system size drastically: a minimal
```
