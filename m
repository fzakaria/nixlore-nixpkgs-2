From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: gecko 2.47.1 -> 2.47.2 and add tests
Date: Thu, 04 Nov 2021 21:20:54 +0000
Message-ID: <125118.rc743211824@nixpkgs.nixlore.dev>
In-Reply-To: <125118.patch.e83531aa220c@nixpkgs.nixlore.dev>
References: <125118@nixpkgs.nixlore.dev> <125118.patch.e83531aa220c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125118#discussion_r743211824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
> @@ -0,0 +1,42 @@
> +{ system ? builtins.currentSystem, pkgs ? import ../.. {
> +  inherit system;
> +  config = { };
> +}, }:

According to github's syntax highlighting something is broken here. Maybe the , is to much?
