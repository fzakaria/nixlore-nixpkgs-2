From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: Test onboarding flow
Date: Sun, 19 Feb 2023 04:18:15 +0000
Message-ID: <217057.rc1111146810@nixpkgs.nixlore.dev>
In-Reply-To: <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
References: <217057@nixpkgs.nixlore.dev> <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217057#discussion_r1111146810
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant/default.nix b/nixos/tests/home-assistant/default.nix
> @@ -1,12 +1,16 @@
> -import ./make-test-python.nix ({ pkgs, lib, ... }:
> +import ../make-test-python.nix ({ pkgs, lib, ... }:
>  
>  let
>    configDir = "/var/lib/foobar";
> +  userName = "admin";
> +  password = "secret";

Funky, unused. Apparently I started tinkering around with this idea in 2021-05.
