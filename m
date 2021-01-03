From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Sun, 03 Jan 2021 21:33:52 +0000
Message-ID: <94680.c753679287@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-753679287
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonna close this, I guess it would be good to try 3.00c in the future. As packaging (at least with most/all features) is a huge effort I'm afraid that might take a while.

I think the upstream system of creating makefiles that try to be autoconf or cmake is not the best approach, it might be good to have a healthy discussion there to see if they can approach this differently. Currently we have to patch so much and work around all the idiosyncrasies in the build system that it's really a hassle to get it properly working. There's also a lot of stuff to test to ensure it's all ok.

Automated tests in nixos might help packaging as well, but that requires some setup as well and I'm not too well versed in the testing system. However, it'll make figuring out updates somewhat smoother as we can test some different setups there.
