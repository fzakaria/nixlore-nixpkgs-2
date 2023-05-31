From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.fetchPypi: deprecate in favor of top-level fetchPypi
Date: Wed, 31 May 2023 14:55:15 +0000
Message-ID: <234043.rc1211855062@nixpkgs.nixlore.dev>
In-Reply-To: <234043.rc1211636379@nixpkgs.nixlore.dev>
References: <234043@nixpkgs.nixlore.dev> <234043.rc1211636379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234043#discussion_r1211855062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -1,4 +1,4 @@
> -lib: self: super:
> +{ lib, fetchPypi }: self: super:

Honestly I am not sure and if it breaks splicing. I don't know if we have a predecessor for this. Maybe it is enough to use a throw like the other packages we move to pkgs.
