From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Tue, 22 Jun 2021 09:35:37 +0000
Message-ID: <127438.c865824449@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-865824449
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @roberth, thank you for fixing that build error.

One remark just to be sure for the future. We now do hackage bumps more rarely, we try to do one bump at the beginning of the merge window and then stabilize everything. Doing random bumps in between has the danger of breaking new stuff. This time the risk was very low because I had done a bump just a few hours before, but in general 

please don‘t just bump Hackage before coordinating with the person opening the haskell-updates PR.
