From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Fri, 07 Aug 2020 22:16:59 +0000
Message-ID: <93469.c670748795@nixpkgs.nixlore.dev>
In-Reply-To: <93469@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#issuecomment-670748795
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adressed your comments and rebased to latest `haskell-updates`. Also updated the commit message.

Edit: Also one meta comment: I very much agree with your reasoning about preffering `appendPatch` vs. using a different branch and as you can see, I switched to using the upstream source. But it would've helped me to see my reasoning stated above being addressed, so it wouldn't feel like you didn't read my PR text and the commit message at all. Something as short as "Besides your reasons I still think it's a bad idea." would have made the review easier to digest for me.
