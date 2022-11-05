From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Sat, 05 Nov 2022 07:17:12 +0000
Message-ID: <199618.c1304429089@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1304429089
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer 252, but depending on the work required, 251 is also fine.

happy to give that a try. I've just rebased patches and currently building to check but ofborg will probably beat my slow computer to it.

I've kept it as a separate commit to revert if required, happy to squash once this passes reviews.

Note I didn't look at musl patches -- this most definitely breaks pkgsMusl.systemd. I can eventually take a look at it if required but upstream openembedded-core does not have patches for systemd >251.4 yet so I'm not sure how you usually proceed with it -- is it ok to break?
