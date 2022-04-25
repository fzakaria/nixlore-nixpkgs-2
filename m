From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Alternative lisp modules
Date: Mon, 25 Apr 2022 08:46:28 +0000
Message-ID: <170149.rc857394835@nixpkgs.nixlore.dev>
In-Reply-To: <170149@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149#discussion_r857394835
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,3 @@
> +{ pkgs ? import <nixpkgs> { }, ... }:
> +
> +pkgs.callPackage ./nix-cl.nix { }

What this level of indirection is used for?
