From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Wed, 25 May 2022 21:10:47 +0000
Message-ID: <170927.rc882118669@nixpkgs.nixlore.dev>
In-Reply-To: <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r882118669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18423,6 +18423,8 @@ with pkgs;
>  
>    inherit (callPackage ../development/libraries/libdwarf { })
>      libdwarf dwarfdump;
> +  libdwarf_0_4 = callPackage ../development/libraries/libdwarf/0.4.nix { };
> +  dwarfdump_0_4 = libdwarf_0_4.bin;

```suggestion
```
With the above change we also no longer need this entry.
