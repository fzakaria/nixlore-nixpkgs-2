From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "qutebrowser: 2.5.4 -> 3.0.0""
Date: Sat, 26 Aug 2023 21:12:28 +0000
Message-ID: <251668.c1694502466@nixpkgs.nixlore.dev>
In-Reply-To: <251668@nixpkgs.nixlore.dev>
References: <251668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251668#issuecomment-1694502466
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly, data loss.

What next, we remove `rm` from `coreutils` because it can be used for `rm -rf`?

If anything, the silent data loss occured when #250171 silently caused an irreversible upgrade to peoples' cookies.  The longer we leave that on `master` the more people will experience this.  By stalling you are causing more of this "cookie loss".

Frankly it smells like stalling as a negotiating tactic while claiming that time is on your side.  That's pretty dishonest.

If this is the big deal that you claim it is why didn't #250171 even touch the release notes?
