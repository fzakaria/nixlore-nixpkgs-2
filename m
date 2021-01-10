From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: unconditionally build with lz4Support
Date: Sun, 10 Jan 2021 11:41:17 +0000
Message-ID: <108936.rc554554655@nixpkgs.nixlore.dev>
In-Reply-To: <108936.patch.579b25b5a82e@nixpkgs.nixlore.dev>
References: <108936@nixpkgs.nixlore.dev> <108936.patch.579b25b5a82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108936#discussion_r554554655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, zlib, xz
>  , lz4 ? null

While we are at it can we also remove this syntactic sugar? Also in line 7.
