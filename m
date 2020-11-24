From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 4.2.0
Date: Tue, 24 Nov 2020 14:40:46 +0000
Message-ID: <104735.rc529595489@nixpkgs.nixlore.dev>
In-Reply-To: <104735.r537558186@nixpkgs.nixlore.dev>
References: <104735@nixpkgs.nixlore.dev> <104735.r537558186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104735#discussion_r529595489
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flood/default.nix b/pkgs/applications/networking/flood/default.nix
> @@ -0,0 +1,11 @@
> +{ pkgs, nodejs, nodePackages, stdenv, lib, ... }:

I believe this should be moved to `pkgs/development/node-packages/default.nix`.
