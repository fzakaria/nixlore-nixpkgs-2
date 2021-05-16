From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Sun, 16 May 2021 11:01:46 +0000
Message-ID: <121708.rc633077039@nixpkgs.nixlore.dev>
In-Reply-To: <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r633077039
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-secret/replace-secret.nix b/pkgs/build-support/replace-secret/replace-secret.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, python3 }:

Perhaps add a check phase here that does some trivial usage of the command so we can be sure it still works without having to run nixos tests.
