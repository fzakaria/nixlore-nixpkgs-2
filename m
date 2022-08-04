From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samuela packages: add mandatory PR notice
Date: Thu, 04 Aug 2022 08:39:46 +0000
Message-ID: <185079.c1204947272@nixpkgs.nixlore.dev>
In-Reply-To: <185079@nixpkgs.nixlore.dev>
References: <185079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185079#issuecomment-1204947272
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is frustrating to see packages break over time, and it causes a headache also for me, having rather large environments of complex packages. Having your Python package in `python-packages.nix` means you get a lot of work done by others for free in the form of dependencies that are provided, but since the ecosystem is so brittle it also means it breaks often, as is the topic here.

I think you need to re-evaluate your expectations. We're talking about the master branch here which is considered unstable. Working with leaf packages that have many dependencies that change a lot and are brittle means you are at risk.

Going forward, I think what we can do is better indicate when large Python updates happen. I don't know how often they happen these days either, but it may be worth reducing how often they happen and perhaps even schedule them. Of course, people that want a *rolling* release will be unhappy then. Trade-offs.
