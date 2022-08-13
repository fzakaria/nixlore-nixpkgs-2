From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: init at 0.157.0
Date: Sat, 13 Aug 2022 18:41:46 +0000
Message-ID: <186309.rc945178137@nixpkgs.nixlore.dev>
In-Reply-To: <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev> <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309#discussion_r945178137
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenvnoCC
> +, fetchurl
> +, makeWrapper
> +, jdk11_headless
> +}:
> +
> +stdenvnoCC.mkDerivation rec {

OfBorg caught this, but not in the way I'd expect (erroring).

```suggestion
stdenvNoCC.mkDerivation rec {
```
