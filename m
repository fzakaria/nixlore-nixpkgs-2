From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.7.0 -> 0.7.3
Date: Fri, 12 Aug 2022 13:44:37 +0000
Message-ID: <185770.rc944480247@nixpkgs.nixlore.dev>
In-Reply-To: <185770.patch.654192bd6315@nixpkgs.nixlore.dev>
References: <185770@nixpkgs.nixlore.dev> <185770.patch.654192bd6315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185770#discussion_r944480247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -1,25 +1,45 @@
> -{ lib, stdenv, rustPlatform, fetchFromGitea, protobuf, testers, Security, garage }:
> +{ lib, stdenv, rustPlatform, fetchFromGitea, openssl, pkg-config, protobuf,
> +  testers, Security, garage }:

```suggestion
{ lib, stdenv, rustPlatform, fetchFromGitea, openssl, pkg-config, protobuf
, testers, Security, garage }:
```
