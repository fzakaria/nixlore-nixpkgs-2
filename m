From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Sat, 21 Aug 2021 09:22:40 +0000
Message-ID: <113330.c903088614@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-903088614
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thanks for noticing this, I was forgetting about it. It looks like 6 distinct dependencies are already enough to break the scripts on darwin so deduplicating is not enough. I should be able to revert my old changes to perltidy and NYTProf, though, let me check.
