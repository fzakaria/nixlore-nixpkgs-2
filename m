From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 24 Aug 2021 08:50:28 +0000
Message-ID: <135477.c904451894@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-904451894
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is another failure for backports-entry-points-selectable
> https://hydra.nixos.org/build/150608595/nixlog/1

I'd propose we merge #123573 into staging-next, then. We only need it for a single package, so can easily get rid of it. The `pytest-randomly` update is not too risky as it only has three direct reverse deps at the moment (mlrose, fonttools and httplib2).
