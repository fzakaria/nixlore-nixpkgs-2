From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Wed, 27 Oct 2021 11:04:06 +0000
Message-ID: <143064.rc737353127@nixpkgs.nixlore.dev>
In-Reply-To: <143064.rc737234397@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.rc737234397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r737353127
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/statix/default.nix b/pkgs/tools/nix/statix/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, withJson ? true }:

What is the reason to remove `withJson` as an option for people if the maintainers are happy to support it
