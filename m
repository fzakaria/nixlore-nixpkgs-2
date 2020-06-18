From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix build
Date: Thu, 18 Jun 2020 00:34:04 +0000
Message-ID: <90626.rc441905023@nixpkgs.nixlore.dev>
In-Reply-To: <90626.patch.94e7fdf439ad@nixpkgs.nixlore.dev>
References: <90626@nixpkgs.nixlore.dev> <90626.patch.94e7fdf439ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90626#discussion_r441905023
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>      repo   = "open-vm-tools";
>      rev    = "stable-${version}";
>      sha256 = "0idh8dqwb1df2di689090k9x1iap35jk3wg8yb1g70byichmscqb";
> +    name   = "${pname}-${version}-source";

```suggestion
```

the default name is intentional https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f
