From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 24 Nov 2021 16:50:46 +0000
Message-ID: <139333.rc756264368@nixpkgs.nixlore.dev>
In-Reply-To: <139333.patch.5f3913799cf5@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.patch.5f3913799cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r756264368
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -0,0 +1,61 @@
> +{ config, lib, pkgs, ... }:

Why split this out into a different file `/misc/mandoc` instead of having both implementations in the same file? The latter feels a lot nicer to navigate.
