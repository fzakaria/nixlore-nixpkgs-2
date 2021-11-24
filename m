From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 24 Nov 2021 16:51:04 +0000
Message-ID: <139333.rc756264603@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc756264368@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc756264368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r756264603
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -0,0 +1,61 @@
> +{ config, lib, pkgs, ... }:

Especially since this file is only like 50 lines long
