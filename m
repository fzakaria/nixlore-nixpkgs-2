From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 107.1 -> 111.1
Date: Thu, 16 Mar 2023 02:16:08 +0000
Message-ID: <221091.rc1138008471@nixpkgs.nixlore.dev>
In-Reply-To: <221091.rc1136992006@nixpkgs.nixlore.dev>
References: <221091@nixpkgs.nixlore.dev> <221091.rc1136992006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221091#discussion_r1138008471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -1,48 +1,35 @@
> -{ stdenv, lib, rust, rustPlatform, fetchgit, fetchpatch
> -, clang, pkg-config, protobuf, python3, wayland-scanner
> +{ stdenv, lib, rustPlatform, fetchgit

I think you fixed this, right?

Oh totally awesome, I now get the "resolve" button on other peoples' comments.  Hooray.
