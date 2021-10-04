From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Mon, 04 Oct 2021 20:48:56 +0000
Message-ID: <140385.c933843766@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933843766
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(lustrate original author here)

I agree that the doc is misleading, my apologies about this.

I think it would be fine to switch to `mv`, but we should clarify the doc to make that absolutely clear like @Artturin said.
We should also make it clear in the docs that the "preserved" directories are no longer going to be found in the `old-root` so that if someone needs to restore to the `old-root`, they'll have to manually `mv` the files back into it.

Finally, I suspect this might require a little note in the release notes to advertise the change of behaviour.
