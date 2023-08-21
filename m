From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Mon, 21 Aug 2023 14:51:27 +0000
Message-ID: <248172.rc1300223727@nixpkgs.nixlore.dev>
In-Reply-To: <248172.patch.556dac072591@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.patch.556dac072591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1300223727
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, zlib
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
