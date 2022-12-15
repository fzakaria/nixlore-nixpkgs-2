From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: only disable assembly on riscv-cross builds
Date: Thu, 15 Dec 2022 12:16:49 +0000
Message-ID: <206230.c1352977481@nixpkgs.nixlore.dev>
In-Reply-To: <206230@nixpkgs.nixlore.dev>
References: <206230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206230#issuecomment-1352977481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, probably. The rebuilds aren't too pleasant, but hundreds of regressed builds are probably worse and I'm not sure about some ugly in-between workaround.

It would rebuild already working non-darwin packages, but I think this might be acceptable.
