From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 20:54:03 +0000
Message-ID: <89572.rc528402896@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528356280@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528356280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528402896
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unbound.nix b/nixos/tests/unbound.nix
> @@ -133,22 +154,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
>            # user that is not permitted to access the unix socket
>            unauthorizeduser = {};
>          };
> -
> -        environment.etc = {

Didn't know it was testing that part of the config. Will put it back.
