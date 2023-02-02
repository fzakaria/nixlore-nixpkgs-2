From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-cli: 0.0.20 -> 0.1.0
Date: Thu, 02 Feb 2023 23:28:08 +0000
Message-ID: <214237.rc1095198517@nixpkgs.nixlore.dev>
In-Reply-To: <214237.patch.9dafc0d27e3a@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev> <214237.patch.9dafc0d27e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237#discussion_r1095198517
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -1,24 +1,28 @@
> -{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv }:
> +{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv, nix-update-script }:

can you sort this?

```suggestion
{ lib, bash, buildGoModule, fetchFromGitHub, getent, nix-update-script, stdenv }:
```
