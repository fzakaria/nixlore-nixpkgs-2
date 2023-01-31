From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix build on ARMv6
Date: Tue, 31 Jan 2023 12:45:43 +0000
Message-ID: <205176.c1410283288@nixpkgs.nixlore.dev>
In-Reply-To: <205176@nixpkgs.nixlore.dev>
References: <205176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205176#issuecomment-1410283288
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR also adds the `armv6k` architecture to `lib.systems`. This makes it possible to build nixpkgs for ARMv6K.

This was already possible before, with `{ system = "armv6l-linux"; gcc.arch = "armv6k"; }`, but if you say it makes sense to treat as a separate architecture, that's fine with me.
