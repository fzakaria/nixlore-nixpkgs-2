From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Thu, 22 Dec 2022 21:26:09 +0000
Message-ID: <205376.rc1055863364@nixpkgs.nixlore.dev>
In-Reply-To: <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1055863364
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, glibc

```suggestion
, stdenv
, fetchzip
, glibc
```
