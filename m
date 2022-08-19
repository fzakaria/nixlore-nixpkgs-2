From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongosh package uses wrong node version v14.20.0 but needs >= 16.15.0
Date: Fri, 19 Aug 2022 03:38:27 +0000
Message-ID: <187337.c1220211994@nixpkgs.nixlore.dev>
In-Reply-To: <187337@nixpkgs.nixlore.dev>
References: <187337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187337#issuecomment-1220211994
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra context:

I'm only trying to use mongosh because nixpkgs didn't have a new enough mongo version packaged that would work. It looks like there was a [WIP PR to fix newer mongo versions](https://github.com/NixOS/nixpkgs/pull/172009) but it seems to have stalled out.

This means that you can't currently connect to mongo with mongosh or the mongo cli that predates it for newer mongo server versions.
