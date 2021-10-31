From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 15:20:01 +0000
Message-ID: <143999.rc739837153@nixpkgs.nixlore.dev>
In-Reply-To: <143999@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999#discussion_r739837153
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/options/options b/pkgs/tools/nix/options/options
> @@ -0,0 +1,81 @@
> +#!/usr/bin/env bash

I am not sure about having the source code of this script inside `nixpkgs` source code. Reading PR https://github.com/NixOS/nixpkgs/pull/129696, it seems that `nixos-option` is inside `nixpkgs` because it is necessary to bootstrap the system.

This is not the case of this script, so I think it would be better to have it on a separate repository.
