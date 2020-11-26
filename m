From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Thu, 26 Nov 2020 22:47:51 +0000
Message-ID: <105071.rc531245489@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc531234687@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc531234687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r531245489
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,30 @@
> +{ pkgs, lib, ... }:
> +with pkgs; with lib; buildGoModule rec {

Thanks for the suggestions. I'll definitely remove the generous use of with, but unless I'm missing something, I'll need to keep `pkgs` as it's required for `buildGoModule`.
