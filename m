From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paros: init at 3.2.13
Date: Wed, 03 Aug 2022 18:18:16 +0000
Message-ID: <185031.rc936998825@nixpkgs.nixlore.dev>
In-Reply-To: <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
References: <185031@nixpkgs.nixlore.dev> <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185031#discussion_r936998825
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/paros/default.nix b/pkgs/tools/security/paros/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv, fetchzip, jdk8, jre8, ant, makeWrapper }:

Please override these in `all-packages.nix`.
```suggestion
{ lib, stdenv, fetchzip, jdk, jre, ant, makeWrapper }:
```
