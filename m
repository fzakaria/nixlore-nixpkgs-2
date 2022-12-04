From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sun, 04 Dec 2022 14:24:57 +0000
Message-ID: <203916.rc1038979628@nixpkgs.nixlore.dev>
In-Reply-To: <203916.rc1038801169@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.rc1038801169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1038979628
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl
> +, linux-pam, libxcrypt
> +}:

One of the reasons we use one attribute per line is better looking diffs.

When in the future a dependency is added or removed, it generates one line for diff, instead of two.
