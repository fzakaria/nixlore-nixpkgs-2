From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 16:34:39 +0000
Message-ID: <209870.c1503738266@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503738266
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build -f . -L llvmPackages_rocm` does not even eval due to `meta.broken` being set to `true`by [0ee533a](https://github.com/NixOS/nixpkgs/commit/0ee533a8e00d7131b7a7d5d6d5f605f18af07426).

`llvmPackages_rocm.clang`
