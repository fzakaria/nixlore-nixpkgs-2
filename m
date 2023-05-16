From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Tue, 16 May 2023 20:27:42 +0000
Message-ID: <226519.r1429339132@nixpkgs.nixlore.dev>
In-Reply-To: <226519@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#pullrequestreview-1429339132
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good to me!

I think my only reservation with this is that it's still not clear how long the fork will actually be maintained (they kept it updated for a bit, but haven't rebased their patches on the newer more invasive swaylock changes over the last two months)

I'm not opposed to just merging this to nixpkgs and removing it later if the fork does become genuinely abandoned, though

Also given it may lag a bit, I think having this as a separate derivation instead of overriding the swaylock one (e.g. to add a `fetchpatch` that pulls down the PR diff) is probably for the best given the upstream PR has already accumulated merge conflicts
