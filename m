From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dbeaver: 7.3.2 -> 7.3.5, build from source and add darwin build
Date: Tue, 19 Jan 2021 04:47:37 +0000
Message-ID: <108417.c762598749@nixpkgs.nixlore.dev>
In-Reply-To: <108417@nixpkgs.nixlore.dev>
References: <108417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108417#issuecomment-762598749
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

I did not test *in depth*, but ran it on the machine I used it previously, it picked up the old profile and worked just as expected.

Good work on figuring out a scheme to make the maven calls reproducible.

For fun I tried to run it on aarch64-linux, the maven artifacts were verified to fetch reproducibly, but a dependency isn't yet available for aarch64, so that didn't work for the time being. (https://github.com/dbeaver/dbeaver/issues/7606)

I haven't taken the time to look at the changes in depth either, but as far as the end-product working, it seems to work just fine.
