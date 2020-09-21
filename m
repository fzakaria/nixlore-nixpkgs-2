From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duf: init at 0.1.0
Date: Mon, 21 Sep 2020 20:58:39 +0000
Message-ID: <98396.rc492342358@nixpkgs.nixlore.dev>
In-Reply-To: <98396.patch.ebe59d915c3c@nixpkgs.nixlore.dev>
References: <98396@nixpkgs.nixlore.dev> <98396.patch.ebe59d915c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98396#discussion_r492342358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/duf/default.nix b/pkgs/tools/misc/duf/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, buildGoModule }:

You could replace ``stdenv`` with ``lib``.
