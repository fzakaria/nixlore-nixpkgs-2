From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.fetchPypi: deprecate in favor of top-level fetchPypi
Date: Wed, 31 May 2023 17:27:19 +0000
Message-ID: <234043.rc1212059918@nixpkgs.nixlore.dev>
In-Reply-To: <234043.rc1211636379@nixpkgs.nixlore.dev>
References: <234043@nixpkgs.nixlore.dev> <234043.rc1211636379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234043#discussion_r1212059918
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -1,4 +1,4 @@
> -lib: self: super:
> +{ lib, fetchPypi }: self: super:

The package set should already be part of `super`, so `super.pkgs.fetchPypi`.
