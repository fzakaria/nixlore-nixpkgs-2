From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Thu, 19 May 2022 11:33:45 +0000
Message-ID: <169105.rc876944513@nixpkgs.nixlore.dev>
In-Reply-To: <169105.rc873606715@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev> <169105.rc873606715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#discussion_r876944513
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
> @@ -0,0 +1,145 @@
> +import ./make-test-python.nix ({lib, pkgs, ...}:
> +let
> +  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''

I did not find a way to execute command `step` in`files` block.
