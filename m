From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 23 Oct 2022 11:09:47 +0000
Message-ID: <191768.rc1002691597@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1001895933@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1001895933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1002691597
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
> @@ -1,4 +1,6 @@
> -import ./make-test-python.nix ({ lib, pkgs, ... }:
> +args@{ pkgs, ... }:

Just checked that it shouldn't be necessary. I took the liberty to just push the change to your branch.
