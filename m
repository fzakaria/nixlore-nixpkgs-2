From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "qutebrowser: 2.5.4 -> 3.0.0""
Date: Sat, 26 Aug 2023 21:16:47 +0000
Message-ID: <251668.c1694503137@nixpkgs.nixlore.dev>
In-Reply-To: <251668@nixpkgs.nixlore.dev>
References: <251668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251668#issuecomment-1694503137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, the silent data loss occured when #250171 silently caused an irreversible upgrade to peoples' cookies. The longer we leave that on `master` the more people will experience this.

The sad news is that #250171 has already made it to nixos-unstable. I think it shouldn't have been merged this fast but we can't do anything about that now.
I'm not saying that having data loss for some people is the worst tradeoff but we should discuss it before taking action.
I'd like to hear your opinion on https://github.com/NixOS/nixpkgs/pull/251671 for example.

> Frankly it smells like stalling as a negotiating tactic while claiming that time is on your side. That's pretty dishonest.

It's not. I just want to have a discussion first.
