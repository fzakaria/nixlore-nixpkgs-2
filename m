From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: Allow transformOptions to override visibility
Date: Wed, 25 May 2022 13:24:44 +0000
Message-ID: <174470.c1137235494@nixpkgs.nixlore.dev>
In-Reply-To: <174470@nixpkgs.nixlore.dev>
References: <174470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174470#issuecomment-1137235494
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual does use it.
I don't think the slight change in semantics will affect anyone, because it's highly likely that user functions do `opt: opt // f opt` where `f` does not set `visible` or `internal` because those did not have any effect.

I like the rename, but I feel like it's more trouble than it's worth.
UPDATE: especially if we're going to re-do the interface with https://gitlab.com/rycee/nmd/-/issues/8
