From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fx_cast_bridge: adopt buildNpmPackage; rename to fx-cast-bridge
Date: Wed, 26 Jul 2023 17:09:27 +0000
Message-ID: <245562.rc1275262151@nixpkgs.nixlore.dev>
In-Reply-To: <245562.patch.ad5505f0b24a@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev> <245562.patch.ad5505f0b24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562#discussion_r1275262151
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -556,6 +556,7 @@ mapAliases ({
>    fuse_exfat = throw "'fuse_exfat' has been renamed to/replaced by 'exfat'"; # Converted to throw 2022-02-22
>    fuseki = throw "'fuseki' has been renamed to/replaced by 'apache-jena-fuseki'"; # Converted to throw 2022-02-22
>    fuse2fs = if stdenv.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
> +  fx_cast_bridge = throw "'fx_cast_bridge' has been renamed to 'fx-cast-bridge'"; # added 2023-07-26

```suggestion
  fx_cast_bridge = fx-cast-bridge; # added 2023-07-26
```
