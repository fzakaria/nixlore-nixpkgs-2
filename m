From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Sun, 06 Aug 2023 04:15:15 +0000
Message-ID: <247437.rc1285149711@nixpkgs.nixlore.dev>
In-Reply-To: <247437.patch.a45a6e18205d@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev> <247437.patch.a45a6e18205d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#discussion_r1285149711
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3006,6 +3006,12 @@ with pkgs;
>  
>    pikchr = callPackage ../tools/graphics/pikchr { };
>  
> +  poop = callPackage ../tools/misc/poop {
> +    zigHook = zigHook.override {
> +      zig = zig_0_11;

```suggestion
      zig = buildPackages.zig_0_11;
```

Cross-compilation magic.
