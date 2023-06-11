From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.7.4 -> 5.0.7
Date: Sun, 11 Jun 2023 20:53:58 +0000
Message-ID: <237122.rc1225922881@nixpkgs.nixlore.dev>
In-Reply-To: <237122.patch.d2c4d21c2f66@nixpkgs.nixlore.dev>
References: <237122@nixpkgs.nixlore.dev> <237122.patch.d2c4d21c2f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237122#discussion_r1225922881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -3,20 +3,20 @@
> [...]
> -        sha256 = "sha256-jRtlnKlrh6If9wy3FqVBtctQO3rZJRwceUWAPmieT4A=";
> +        sha256 = "sha256-cE8INLRwUoYTRuWu6lQNSB3DEq23Zo9zAa3eOkh2LJM=";
>        }
>      else if stdenv.system == "aarch64-linux" then
>        fetchurl {
>          url = downloads + "/Whalebird-${version}-linux-arm64.tar.bz2";
> -        sha256 = "sha256-gWCBH2zfhJdJ3XUAxvZ0+gBHye5uYCUgX1BDEoaruxY=";
> +        sha256 = "sha256-RtFUVWQIgcqqYR35600Xg3XMONLPjUdC2jY2aCc8+cY=";

```suggestion
        hash = "sha256-RtFUVWQIgcqqYR35600Xg3XMONLPjUdC2jY2aCc8+cY=";
```
