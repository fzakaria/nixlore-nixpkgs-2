From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pacmc: init at 0.5.2
Date: Thu, 18 Aug 2022 14:39:27 +0000
Message-ID: <177032.rc949230124@nixpkgs.nixlore.dev>
In-Reply-To: <177032.patch.d42bbe534451@nixpkgs.nixlore.dev>
References: <177032@nixpkgs.nixlore.dev> <177032.patch.d42bbe534451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177032#discussion_r949230124
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/pacmc/default.nix b/pkgs/tools/games/minecraft/pacmc/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, jre
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
