From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lf: fix panic error on systems where user is not in /etc/passwd
Date: Wed, 26 Oct 2022 20:20:06 +0000
Message-ID: <196614.rc1006148790@nixpkgs.nixlore.dev>
In-Reply-To: <196614.patch.9252229990ff@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev> <196614.patch.9252229990ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614#discussion_r1006148790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/lf/default.nix b/pkgs/applications/file-managers/lf/default.nix
> @@ -1,4 +1,8 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ lib, stdenv
> +,buildGoModule
> +,fetchFromGitHub
> +,installShellFiles

```suggestion
{ lib
, stdenv
, buildGoModule
, fetchFromGitHub
, installShellFiles
```
