From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 09:36:09 +0000
Message-ID: <236839.rc1226373556@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226354649@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226354649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226373556
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,39 @@
> +{ buildGoModule, lib, installShellFiles, fetchFromGitHub }:
> +let short_hash = "7447a09";
> +in buildGoModule rec {

No problem. I was using [serokell/nixfmt](https://github.com/serokell/nixfmt) to do the auto formatting (Home manager module use it).
