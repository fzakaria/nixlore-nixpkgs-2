From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codeql: 2.5.9 -> 2.6.2, support darwin
Date: Sat, 02 Oct 2021 00:16:33 +0000
Message-ID: <136592.rc720596309@nixpkgs.nixlore.dev>
In-Reply-To: <136592.patch.1d369f096343@nixpkgs.nixlore.dev>
References: <136592@nixpkgs.nixlore.dev> <136592.patch.1d369f096343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136592#discussion_r720596309
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -1,26 +1,18 @@
> [...]
> -, freetype
> -, alsa-lib
> -, jdk11
> -, curl
> -, lttng-ust
> -, autoPatchelfHook
> -}:
> +{ lib, stdenv, fetchzip, zlib, xorg, freetype, alsa-lib, jdk11, curl, lttng-ust

Remove unused inputs:

```suggestion
{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl
```
