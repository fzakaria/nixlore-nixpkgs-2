From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Fri, 22 Jan 2021 09:09:30 +0000
Message-ID: <110375.rc562487309@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562487309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convco/default.nix b/pkgs/development/tools/convco/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, stdenv, libiconv, openssl, perl, pkg-config,
> +}:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, stdenv, libiconv, openssl, perl, pkg-config }:
```
