From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 16:07:22 +0000
Message-ID: <89572.rc528356280@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528356280
X-GitHub-Login: andir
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

Why did you remove the part that is used to test configuration reloading?
