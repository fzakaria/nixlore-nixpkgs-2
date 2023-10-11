From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: default to speech synthesis enabled
Date: Wed, 11 Oct 2023 15:32:24 +0000
Message-ID: <259534.c1757968142@nixpkgs.nixlore.dev>
In-Reply-To: <259534@nixpkgs.nixlore.dev>
References: <259534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259534#issuecomment-1757968142
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I am happy to have `speechd` enabled by default, as a matter of fact I landed here because firefox told me "You cannot use speech synthesis because the Speech Dispatcher library is missing", which displeased me.

Yet, the [closure size delta no longer being a requirement of the PR template](https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-1030844926), and reading a message warning about it, it would have been good to confirm it.

This could have given both a reason and a start for another PR to make `-full` and/or `-small` variants to select the closure size (which, security-wise, is also impacting the attack surface), to follow a pattern found elsewhere in Nixpkgs. Because there is reason to wager that recompiling `firefox` is not pratical for most users, hence the default is currently the only pratical choice.
