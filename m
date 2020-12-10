From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Thu, 10 Dec 2020 12:58:26 +0000
Message-ID: <105674.c742505274@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-742505274
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xwvvvvwx

> it seems that an appimage build with patched binaries is the way forward here. If you agree I'll revert to that?

It's ok with me. I appreciate your effort. Could you add also add a comment explaining why source builds are currently not possible with a link to this PR?

> Also as a side note I don't understand the ofborg error here, the package builds fine for me locally. What am I missing?

Perhaps the test is attempting a network request?

@xla

Would it be possible to eventually remove unstable rust features? If so, I think it's best if we create a new issue upstream so that we could switch to doing source builds when it's ready.
