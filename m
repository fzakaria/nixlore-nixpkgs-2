From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpiboot: stabilize
Date: Sat, 31 Jul 2021 00:13:52 +0000
Message-ID: <132181.rc680275192@nixpkgs.nixlore.dev>
In-Reply-To: <132181.patch.1a182deb8c3c@nixpkgs.nixlore.dev>
References: <132181@nixpkgs.nixlore.dev> <132181.patch.1a182deb8c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132181#discussion_r680275192
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8567,7 +8567,7 @@ in
>  
>    rpi-imager = libsForQt5.callPackage ../tools/misc/rpi-imager { };
>  
> -  rpiboot-unstable = callPackage ../development/misc/rpiboot/unstable.nix { };
> +  rpiboot = callPackage ../development/misc/rpiboot/unstable.nix { };

Maybe we can rename `pkgs/development/misc/rpiboot/unstable.nix` to `pkgs/development/misc/rpiboot/default.nix` too?

```suggestion
  rpiboot = callPackage ../development/misc/rpiboot { };
```
