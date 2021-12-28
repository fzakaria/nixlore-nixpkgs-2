From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 01:37:05 +0000
Message-ID: <152392.r840608363@nixpkgs.nixlore.dev>
In-Reply-To: <152392@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#pullrequestreview-840608363
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't those breaking changes? Not sure if we can just change the function signatures inside the our library.

This can break a lots of other projects that depends on functions inside the `nixpkgs.lib`.
