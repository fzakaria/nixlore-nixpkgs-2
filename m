From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] haskell.packages: update
Date: Sat, 05 Jun 2021 00:40:24 +0000
Message-ID: <125429.c855155852@nixpkgs.nixlore.dev>
In-Reply-To: <125429@nixpkgs.nixlore.dev>
References: <125429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125429#issuecomment-855155852
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our “CI” aggregate jobs are all green now (or at least they will be as soon as `reflex-dom` also builds on hydra). I'll check for further unwanted regressions tomorrow since I am still a bit sceptical that we have everything important on our list already. A non-exhaustive list of stuff I encountered we should add somewhere (to be expanded):

* haskell-ci should become maintained, it slipped through the cracks last time around
* The diagrams-* libs are kind of important and we may want to make some of them maintained
