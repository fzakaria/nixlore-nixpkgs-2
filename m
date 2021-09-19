From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: switch back to default stdenv.
Date: Sun, 19 Sep 2021 16:27:34 +0000
Message-ID: <138540.r758166124@nixpkgs.nixlore.dev>
In-Reply-To: <138540@nixpkgs.nixlore.dev>
References: <138540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138540#pullrequestreview-758166124
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux with

    nix-build -E 'with import <nixpkgs> {}; libdnf.override { stdenv = clangStdenv; }' -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/pull/138540/head

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
