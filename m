From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 16:13:21 +0000
Message-ID: <162535.rc821826925@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r821826925
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pacemaker.nix b/nixos/tests/pacemaker.nix
> @@ -0,0 +1,110 @@
> +import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {

Missing in `all-tests.nix`.
