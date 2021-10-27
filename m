From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Wed, 27 Oct 2021 20:29:58 +0000
Message-ID: <143064.rc737821407@nixpkgs.nixlore.dev>
In-Reply-To: <143064.rc737234397@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.rc737234397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r737821407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/statix/default.nix b/pkgs/tools/nix/statix/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, withJson ? true }:

> What is the reason to remove withJson as an option for people if the maintainers are happy to support it

That we don't need useless options which no one ever wants to switch.
If you can enable it by default without having any big disadvantage except a little longer build time we should just enable it.
