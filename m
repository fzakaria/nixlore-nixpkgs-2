From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Tue, 22 Aug 2023 12:59:37 +0000
Message-ID: <250584.rc1301611608@nixpkgs.nixlore.dev>
In-Reply-To: <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
References: <250584@nixpkgs.nixlore.dev> <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250584#discussion_r1301611608
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, buildGo118Module, fetchFromGitHub }:

are you using stdenv anywhere? if not, can be removed
