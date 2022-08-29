From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdfgo: init at git commit 9f0b3325eed3
Date: Mon, 29 Aug 2022 09:41:31 +0000
Message-ID: <188351.rc957101194@nixpkgs.nixlore.dev>
In-Reply-To: <188351.rc956786447@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev> <188351.rc956786447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351#discussion_r957101194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +
> +buildGo118Module rec {

You posted the chain of failed builds but not the log of tdfgo and without that we can't help you.

I am assuming you are trying this on nixos 22.11. For contributions please build the package on a checkout of nixpkgs master and test the package from there.
