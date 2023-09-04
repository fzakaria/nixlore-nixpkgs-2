From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Mon, 04 Sep 2023 17:25:11 +0000
Message-ID: <251397.c1705561467@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-1705561467
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That helped me find the problem - it's actually in my personal overlay that I'm using to grab the Professional edition instead of the Community edition. The overlay is nuking the FHS environment's buildCommand. No changes needed on this side.

I'll bump the version to the latest upstream and mark the PR as RFR. Thanks @buckley310. :)
