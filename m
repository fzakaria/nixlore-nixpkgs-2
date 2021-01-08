From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defaultCrateOverrides: override crates necessary for building sequoia
Date: Fri, 08 Jan 2021 16:28:53 +0000
Message-ID: <108782.rc554049612@nixpkgs.nixlore.dev>
In-Reply-To: <108782.rc554044535@nixpkgs.nixlore.dev>
References: <108782@nixpkgs.nixlore.dev> <108782.rc554044535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108782#discussion_r554049612
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -1,6 +1,7 @@
>  { stdenv, pkgconfig, curl, darwin, libiconv, libgit2, libssh2,

This affects the whole file, so I put it into a second commit.
