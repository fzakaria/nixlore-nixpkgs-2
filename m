From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Thu, 28 Sep 2023 12:20:22 +0000
Message-ID: <214932.rc1340048487@nixpkgs.nixlore.dev>
In-Reply-To: <214932.rc1191507017@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev> <214932.rc1191507017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#discussion_r1340048487
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/9base/default.nix b/pkgs/tools/system/9base/default.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, pkg-config
> +, patches ? [ ]

This is a pretty common convention among suckless tools in nixpkgs as they're expected to be patched so I'd rather leave it but if you insist I'll drop it
