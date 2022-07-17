From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use disallowedRequisites to check forbidden requisites
Date: Sun, 17 Jul 2022 04:41:34 +0000
Message-ID: <168590.c1186395920@nixpkgs.nixlore.dev>
In-Reply-To: <168590@nixpkgs.nixlore.dev>
References: <168590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168590#issuecomment-1186395920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build -f . -L stdenv` built successfully on top of [0e48ac0](https://github.com/NixOS/nixpkgs/commit/0e48ac04695271ec69706e67f3cd2b358ce5c85d) (i.e. today's staging) on x86_64-linux.

Also on powerpc64le-linux, on top of the same commit, plus #181802.
