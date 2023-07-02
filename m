From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Sun, 02 Jul 2023 17:49:38 +0000
Message-ID: <237651.rc1249661858@nixpkgs.nixlore.dev>
In-Reply-To: <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1249661858
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, fetchFromGitHub, stdenv, makeWrapper, buildMaven, maven, jdk8 }:
> +let
> +  jdk = jdk8;

```suggestion
```
