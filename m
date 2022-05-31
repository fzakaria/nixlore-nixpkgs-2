From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Tue, 31 May 2022 13:59:54 +0000
Message-ID: <175341.c1142175441@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#issuecomment-1142175441
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reuse the same nixpkgs evaluation

This seems like a valid requirement. Maybe talk to Eelco about merging [`builtins.memoise`](https://github.com/NixOS/nix/tree/memoise)? The alternative is actually enumerating all configs in nested attrsets and having a helper query those before returning the nixpkgs invocation. That would complicate the code quite a bit, unlike `memoise`.
