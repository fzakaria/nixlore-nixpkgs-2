From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Thu, 24 Dec 2020 21:37:28 +0000
Message-ID: <107547.rc548752138@nixpkgs.nixlore.dev>
In-Reply-To: <107547.patch.13e3d2bc4bce@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev> <107547.patch.13e3d2bc4bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#discussion_r548752138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/14.nix b/pkgs/development/compilers/openjdk/14.nix
> @@ -0,0 +1,157 @@
> [...]
> +    version = "${major}${update}${build}";
> +
> +    src = fetchurl {
> +      url = "http://hg.openjdk.java.net/jdk-updates/jdk${major}u/archive/jdk-${version}.tar.gz";
> +      sha256 = "1s1pc6ihzf0awp4hbaqfxmbica0hnrg8nr7s0yd2hfn7nan8xmf3";
> +    };
> +
> +    nativeBuildInputs = [ pkgconfig autoconf ];

```suggestion
    nativeBuildInputs = [ pkg-config autoconf ];
```
