From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Mon, 03 May 2021 09:32:16 +0000
Message-ID: <121427.c831141768@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-831141768
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-reading this thread, I realize closing the PR without any comments was rude for both you and endgame who take some time to review the PR. It was not my initial intention, all my apologies about this poor communication from my end.

-----------------------

> Is install really atomically? 

Actually, I was wrong, it is not. At least in gnu coreutils. See https://github.com/coreutils/coreutils/blob/master/src/install.c#L473 and https://github.com/coreutils/coreutils/blob/master/src/install.c#L670 (we're copying the file before changing the ownership attributes).

This is a falsehood I've been cargo-culting for a while. Thanks for questioning this and indirectly nerd-sniping me :)

-----------------------

As I mentioned earlier, I do not use NSD anymore and I don't see much value in this patch. I'm not really willing to invest more time into this. I'm not deleting this branch on purpose: feel free to take any part of this commit you need if you feel like it.

-----------------------

Again, apologies for the poor communication.
