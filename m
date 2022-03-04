From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-randr: init at 0.1.1
Date: Fri, 04 Mar 2022 10:54:47 +0000
Message-ID: <162468.rc819469687@nixpkgs.nixlore.dev>
In-Reply-To: <162468.patch.387905aa1436@nixpkgs.nixlore.dev>
References: <162468@nixpkgs.nixlore.dev> <162468.patch.387905aa1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162468#discussion_r819469687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gnome-randr/default.nix b/pkgs/tools/wayland/gnome-randr/default.nix
> @@ -0,0 +1,32 @@
> +{
> +  dbus,
> +  fetchFromGitHub,
> +  lib,
> +  pkg-config,
> +  rustPlatform,

```suggestion
{ lib
, fetchFromGitHub
, dbus
, pkg-config
, rustPlatform
```
