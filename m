From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sun, 11 Apr 2021 18:03:11 +0000
Message-ID: <118897.c817347403@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817347403
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was going by @SuperSandro2000 's approval. We don't _tend_ to backport to stable for new features, unless it's particularly painful to do without them.

Ah okay, didn't know that, thanks for explaining it! Maybe I'll send a PR that adds this info to `CONTRIBUTING.md`, might prevent this in the future (because that was what I found before opening the PR). Then I would be fine with closing this issue and I'll just pick rustup from `unstable` or somewhere else.

> FWIW I did a bisect and it's [rust-lang/rustup@1b6ff17](https://github.com/rust-lang/rustup/commit/1b6ff176d54de66b9580393985658c6c416d7464) that introduces the issue. Which of course is still a big haystack.

Yeah, that looks like it doesn't help much. Is the version from unstable or master compiling on your machine?
