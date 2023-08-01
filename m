From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 21:17:39 +0000
Message-ID: <245322.c1661112307@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#issuecomment-1661112307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once OfBorg finishes eval I'll push four more commits that use `stdenv.isAvailable` to replace abuses of `meta.broken` for `p11-kit`, `emacs`, `recoll`, and `xdg-utils`, all of which require that the build platform is able to execute `hostPlatform` binaries.
