From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] cachix-agent: add host
Date: Sun, 11 Sep 2022 21:08:08 +0000
Message-ID: <190846.rc967888370@nixpkgs.nixlore.dev>
In-Reply-To: <190846.patch.1421fea312e0@nixpkgs.nixlore.dev>
References: <190846@nixpkgs.nixlore.dev> <190846.patch.1421fea312e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190846#discussion_r967888370
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -29,6 +29,12 @@ in {
>        description = "Profile name, defaults to 'system' (NixOS).";
>      };
>  
> +    host = mkOption {
> +      type = types.str;
> +      default = null;
> +      description = lib.mdDoc "Cachix uri to use.";

```suggestion
      description = "Cachix uri to use.";
```
