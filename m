From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Sun, 30 Oct 2022 04:58:42 +0000
Message-ID: <194345.c1296109772@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1296109772
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this has the same issues as `closureInfo`, as described in [#123943 (review)](https://github.com/NixOS/nixpkgs/pull/123943#pullrequestreview-691704204) and [NixOS/nix#4840](https://github.com/NixOS/nix/issues/4840)

I don't think so.  This PR doesn't involve `nix-store --load-db`.

This PR doesn't try to separate the DB from the store paths and then restore the store paths using substituters.  As you noted in #123943, that's what caused the problems.
