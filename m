From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:15:17 +0000
Message-ID: <135966.rc877502767@nixpkgs.nixlore.dev>
In-Reply-To: <135966.r979203133@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.r979203133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877502767
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildGoModule, fetchFromGitLab, nix, subversion }:

This is already packaged and can be removed
