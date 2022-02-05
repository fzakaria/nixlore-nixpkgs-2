From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 12:11:02 +0000
Message-ID: <156113.rc800051633@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc799991826@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc799991826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r800051633
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {

I'm not sure of how to migrate to `buildGoPackage`. If it's still acceptable until all the tools are merged, let's keep it that way for now.

The package seems to build just fine with the default version of the channel (1.16) for me (without the web UI for now).
