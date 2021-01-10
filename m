From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: unconditionally build with lz4Support
Date: Sun, 10 Jan 2021 12:37:48 +0000
Message-ID: <108936.rc554561457@nixpkgs.nixlore.dev>
In-Reply-To: <108936.rc554554655@nixpkgs.nixlore.dev>
References: <108936@nixpkgs.nixlore.dev> <108936.rc554554655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108936#discussion_r554561457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, zlib, xz
>  , lz4 ? null

> without (a working) lz4

Nix complains if it is broken or not available on your platform.

I talked about this recently and it makes no difference code wise.
