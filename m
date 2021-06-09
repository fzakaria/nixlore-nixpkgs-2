From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.websockets: 8.1 -> 9.1
Date: Wed, 09 Jun 2021 12:07:34 +0000
Message-ID: <123283.c857638787@nixpkgs.nixlore.dev>
In-Reply-To: <123283@nixpkgs.nixlore.dev>
References: <123283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123283#issuecomment-857638787
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As far as Chia is concerned, the pytestCheckPhase now takes hours and fails. Looking into it. Did anyone get it to run?
>
> I'm testing without chia as those tests take 2.5 h to run for me.

I figured that if you remove pytest-asyncio it goes back to <30 minutes. short term we can go there. Long term I'm going to investigate further.
