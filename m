From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Mon, 15 Aug 2022 15:13:48 +0000
Message-ID: <185320.rc945857902@nixpkgs.nixlore.dev>
In-Reply-To: <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r945857902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, buildGoModule, fetchFromGitHub, callPackage, stuffbin }:
> +buildGoModule rec {

```suggestion
{ lib, buildGoModule, fetchFromGitHub, callPackage, stuffbin }:

buildGoModule rec {
```
