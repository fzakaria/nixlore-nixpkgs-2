From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Wed, 28 Jun 2023 01:49:32 +0000
Message-ID: <238657.rc1244565232@nixpkgs.nixlore.dev>
In-Reply-To: <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1244565232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, pkg-config
> +, libtermkey
> +, unibilium
> +, libtool
> +,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
