From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Sat, 20 Feb 2021 17:14:53 +0000
Message-ID: <113330.c782717331@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-782717331
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks @veprbl @aanderse for all the help! I have submitted a PR changing `addToSearchPath`, it seems like the sensible option. Assuming it does not break anything, of course. If the change works well, I will undo the unnecessary `shortenPerlShebang`.
