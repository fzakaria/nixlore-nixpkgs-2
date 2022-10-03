From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 03 Oct 2022 22:46:28 +0000
Message-ID: <173225.r1129115668@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#pullrequestreview-1129115668
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I think this looks good. I am about to upstream the changes for the capnp compile patch upstream, so in future version this would not be needed anymore.

I have no idea yet why the aarrch tests are not fully working on darwin (I suspect we might need the `checkPhase = "TEST_TMPDIR=$TMPDIR make test";` in UHDM), but I leave that for later to iterate (I'll do some direct experiments so that we don't have to do this through a cumbersome review back and forth).

So, ready for submission!

Reviewed-by: hzeller <hzeller@users.noreply.github.com>
