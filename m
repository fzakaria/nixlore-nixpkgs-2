From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 03 Jan 2021 20:15:37 +0000
Message-ID: <107238.rc551049488@nixpkgs.nixlore.dev>
In-Reply-To: <107238.patch.f52263ced093@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev> <107238.patch.f52263ced093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#discussion_r551049488
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
> @@ -1,4 +1,7 @@
> -{ stdenv, fetchurl, m4, cxx ? true, withStatic ? true }:

I think this should have been `withStatic ? false` all along, without a comment to justify it.
