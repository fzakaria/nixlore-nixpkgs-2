From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilator: set doCheck to true
Date: Sun, 17 Jan 2021 10:07:37 +0000
Message-ID: <109493.c761765175@nixpkgs.nixlore.dev>
In-Reply-To: <109493@nixpkgs.nixlore.dev>
References: <109493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109493#issuecomment-761765175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is iterating through CI the best way?

No, because it takes a long time and especially in big PRs keeps ofborg busy. Testing locally is always preferred.

> I didn't see a great option for testing this on NixOS locally (VirtualBox?).

You can use virtualbox or vagrant if you like https://github.com/nix-community/nixbox.

> do we ignore the "neutral checks" that failed?

That should be the same or similar checks that failed for me. I honestly don't know why they are neutral but the tests need to pass for amd64 linux at least. For darwin we can disable them.

> I don't see any new failure emails from Sandro. Does that mean this is ready for review?

I am just busy with a lot of PRs and didn't have the time to take another look at this.
