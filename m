From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Fri, 30 Jun 2023 10:09:35 +0000
Message-ID: <240683.rc1247698045@nixpkgs.nixlore.dev>
In-Reply-To: <240683@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1247698045
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,52 @@
> -{ lib, stdenv, buildGoPackage, fetchurl
> -, cmake, xz, which, autoconf
> -, ncurses6, libedit, libunwind
> -, installShellFiles
> -, removeReferencesTo, go
> +{ lib
> +, stdenv

```suggestion
, stdenv
, fetchurl
```
