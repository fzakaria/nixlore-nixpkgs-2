From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 22 Oct 2022 10:55:11 +0000
Message-ID: <191768.rc1002441265@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1001895933@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1001895933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1002441265
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
> @@ -1,4 +1,6 @@
> -import ./make-test-python.nix ({ lib, pkgs, ... }:
> +args@{ pkgs, ... }:

I, uhh, actually don't know. I copied the style from Nextcloud test suite. Would love someone to figure that out for me!
