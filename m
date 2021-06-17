From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38: 3.8.9 -> 3.8.10; python39: 3.9.4 -> 3.9.5; python310: 3.10.0a5 -> 3.10.0b2
Date: Thu, 17 Jun 2021 14:45:09 +0000
Message-ID: <127171.c863302407@nixpkgs.nixlore.dev>
In-Reply-To: <127171@nixpkgs.nixlore.dev>
References: <127171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127171#issuecomment-863302407
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We wanted to do a python-unstable run, would it be appropriate to retarget to python-unstable, or should it go to staging?

No need, patch releases seldom cause any trouble.

> Okay, thanks for the pointers. python310.tests fails like this. Looking into that later tonight.

That seem to be an upstream bug. I think we can ignore it.
