From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 11:04:04 +0000
Message-ID: <260068.c1774950540@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1774950540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and produce the right (statically or dynamically linked) binary

How do I know if it's the right one?  Is there some invocation which was segfaulting before?  Or producing the wrong output?

If there is some property of these builds that is important to you, please consider adding a test to `tests.cross.sanity`.  It's the closest thing we have to CI for cross compilation, because OfBorg.
