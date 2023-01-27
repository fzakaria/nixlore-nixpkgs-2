From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Fri, 27 Jan 2023 19:05:18 +0000
Message-ID: <212801.rc1089321426@nixpkgs.nixlore.dev>
In-Reply-To: <212801.rc1088505054@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.rc1088505054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1089321426
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,35 @@
> +{ pkgs }:
> +with pkgs;

Instead of using `{pkgs}: with pkgs; ...` you should use ` { jdk, rlwrap }: ...`.
