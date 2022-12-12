From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.stdenv.hooks: add more tests
Date: Mon, 12 Dec 2022 10:23:36 +0000
Message-ID: <205623.rc1045643929@nixpkgs.nixlore.dev>
In-Reply-To: <205623.patch.630bb71ac521@nixpkgs.nixlore.dev>
References: <205623@nixpkgs.nixlore.dev> <205623.patch.630bb71ac521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205623#discussion_r1045643929
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
> @@ -0,0 +1,130 @@
> +{ stdenv, pkgs }:
> +
> +# ordering should match defaultNativeBuildInputs

I'd just embrace the chaos and/or sort alphabetically.
This is about the attrs below?
