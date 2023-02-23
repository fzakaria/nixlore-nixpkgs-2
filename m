From: "sirkonst" <sirkonst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: 2.0.1 -> 2.3.1
Date: Thu, 23 Feb 2023 08:07:33 +0000
Message-ID: <217715.c1441347556@nixpkgs.nixlore.dev>
In-Reply-To: <217715@nixpkgs.nixlore.dev>
References: <217715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217715#issuecomment-1441347556
X-GitHub-Login: sirkonst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed `makeWrapper` to `makeBinaryWrapper` because on nixos-unstable edgedb crashes to segfault for some operations (incl. `edgedb project init`).  Also `makeBinaryWrapper` works as well for 22.11 release too (checked manually).
