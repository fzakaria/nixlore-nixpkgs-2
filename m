From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Thu, 26 Nov 2020 22:56:16 +0000
Message-ID: <105071.rc531247087@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc531234687@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc531234687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r531247087
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,30 @@
> +{ pkgs, lib, ... }:
> +with pkgs; with lib; buildGoModule rec {

I've figured this out: I can just put required functions in this function's set and it'll work out.
