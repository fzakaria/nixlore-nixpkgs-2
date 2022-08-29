From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Mon, 29 Aug 2022 08:55:20 +0000
Message-ID: <186894.rc957059139@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r957059139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  runCommand,
> +  installShellFiles,
> +}:
> +buildGoModule rec {

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, runCommand
, installShellFiles
}:

buildGoModule rec {
```

In nixpkgs the contradicting formatting style of alejandra can't be used.
