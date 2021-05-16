From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Sun, 16 May 2021 14:07:15 +0000
Message-ID: <121708.rc633095378@nixpkgs.nixlore.dev>
In-Reply-To: <121708.rc633077039@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.rc633077039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r633095378
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-secret/replace-secret.nix b/pkgs/build-support/replace-secret/replace-secret.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, python3 }:

Yeah, that's a good idea. I added two simple checks. If the diff looks okay to you, I'll squash it.
