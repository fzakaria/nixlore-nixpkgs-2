From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Mon, 16 May 2022 11:18:14 +0000
Message-ID: <169105.rc873606715@nixpkgs.nixlore.dev>
In-Reply-To: <169105.patch.6e8e1faabeb4@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev> <169105.patch.6e8e1faabeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#discussion_r873606715
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
> @@ -0,0 +1,145 @@
> +import ./make-test-python.nix ({lib, pkgs, ...}:
> +let
> +  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''

We should hardcode certificates here, for the reasons explained in https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505410235
