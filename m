From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Sun, 23 Jul 2023 21:53:05 +0000
Message-ID: <242764.rc1271562741@nixpkgs.nixlore.dev>
In-Reply-To: <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1271562741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,48 @@
> +{ ant, fetchsvn, jdk, jre8, lib, makeWrapper, stdenv, unzip }:
> +
> +stdenv.mkDerivation rec {
> +

```suggestion
```
