From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 14:37:40 +0000
Message-ID: <179425.rc908565553@nixpkgs.nixlore.dev>
In-Reply-To: <179425.r1021858087@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.r1021858087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908565553
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phylactery.nix b/nixos/tests/phylactery.nix
> @@ -0,0 +1,19 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {

Separate this into its own commit. `nixos/tests: add phlactery`
