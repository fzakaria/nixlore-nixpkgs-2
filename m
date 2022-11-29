From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Fix GApps wrapping
Date: Tue, 29 Nov 2022 12:16:56 +0000
Message-ID: <203534.c1330541093@nixpkgs.nixlore.dev>
In-Reply-To: <203534@nixpkgs.nixlore.dev>
References: <203534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203534#issuecomment-1330541093
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the integration tests work for you? Here they seem to fail, but maybe it's a different failure?
> 
> @ofborg test keepassxc

It seems to be stuck at `waiting for foo.kdbx to appear on screen`, which I can reproduce locally.
Probably because of `Failed to open database file foo.kdbx: not found` (in an previous subtest) but I do not have enough knowledge about the test infrastructure to investigate this.
At least it doesn't crash anymore at ctrl-o.
