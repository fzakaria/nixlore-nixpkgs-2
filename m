From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juju: init at 2.8.7
Date: Mon, 05 Jul 2021 15:27:33 +0000
Message-ID: <129279.rc664010370@nixpkgs.nixlore.dev>
In-Reply-To: <129279.patch.91ca0b9602e1@nixpkgs.nixlore.dev>
References: <129279@nixpkgs.nixlore.dev> <129279.patch.91ca0b9602e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129279#discussion_r664010370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/juju/default.nix b/pkgs/applications/networking/juju/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, pkgs, ... }:
> +pkgs.buildGoModule rec {

```suggestion
{ lib, fetchFromGitHub }:

pkgs.buildGoModule rec {
```
