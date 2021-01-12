From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Tue, 12 Jan 2021 23:43:09 +0000
Message-ID: <109235.rc556169497@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc556167136@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc556167136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r556169497
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, autoreconfHook
> +{pkgs, lib, stdenv, fetchurl, autoreconfHook

I think the author can also use `xorg` that is already passed here too: https://github.com/NixOS/nixpkgs/pull/109235/files#diff-e0d4a136479523bc5cfaf6a3bf53dcdb52dd51911f7fbaf199a0136e8e49371fL2
