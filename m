From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Sat, 17 Oct 2020 09:21:37 +0000
Message-ID: <100732.c710782526@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-710782526
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t have a strong opinion about this. On the one hand this is neat.

On the other hand I think the haskell.lib is already a very crowded place and this are a lot lines of code. And it never occured to me to be annoyed by the order of arguments. I think if we had the `$` or the `.` operators from Haskell in nix I would think more strongly about this, but since we have to explicitly bracket anyways I don‘t see a huge advantage.

So, yeah, not sure … (But I don‘t intend and don‘t feel like I have the authority to veto this.)

Maybe if someone showed me some real examples of code that would be much prettier with this I would be more enthusiastic.
