From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 29 Dec 2021 17:29:26 +0000
Message-ID: <139333.rc776428107@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc756264368@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc756264368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r776428107
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -0,0 +1,61 @@
> +{ config, lib, pkgs, ... }:

I just tried it, but it is very annoying work merging the files — whilst also making the resulting file a harder to understand, so I would like to at least postpone this change. I added a note to `documentation.nix` where the actual implementations are defined, so hopefully nobody gets lost at least.
