From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 14:54:51 +0000
Message-ID: <121713.c835392500@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835392500
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned by the volume of requests this will issue against Hydra, and the amount of load it may cause. Ideally it would execute fewer, more efficient requests to Hydra. How many people do you anticipate will run this per week?

Yeah. I totally understand. I am working on making the number of requests as low as possible by caching, etc.

It would probably depend a bit of the efficiency we reach in the end. But we roughly plan to run this script once, by only one person per haskell-updates merge request.
