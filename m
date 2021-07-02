From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seatd: Fix cross-compilation
Date: Fri, 02 Jul 2021 17:06:39 +0000
Message-ID: <129006.c873139627@nixpkgs.nixlore.dev>
In-Reply-To: <129006@nixpkgs.nixlore.dev>
References: <129006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129006#issuecomment-873139627
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Builds with nix build https://github.com/primeos/nixpkgs/archive/seatd.tar.gz#pkgsCross.aarch64-multiplatform.seatd. It does indeed not build on master.
