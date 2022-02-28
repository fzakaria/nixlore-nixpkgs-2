From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 28 Feb 2022 22:10:08 +0000
Message-ID: <156533.c1054711567@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1054711567
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be feasible for option trees to just be desugared to submodules and in the process cleaning up the code

It occurred to me too, but it wasn't clear to me whether it will be effective.
Calling back to "high-level" functions like `submodule` may not be great for performance, so it seems like it'd be a significant rethink. Not something I'll explore in this PR.
