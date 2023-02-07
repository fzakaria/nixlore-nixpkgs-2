From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Tue, 07 Feb 2023 06:00:05 +0000
Message-ID: <207270.c1420241653@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1420241653
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to do this, but I'm not sure what approach to take on it.
This seems as good a place as any to ask, as there are no maintainers listed on the package.

Should the goal be to support multiple versions on master (`netdata_1_37_1`, `netdata_1_38_0`), and then have a `netdata` or `netdata_latest` alias that points to the appropriate package?
I kind of like this option best of these two :point_up:

Or alternatively, we just make no changes on master, and make all the changes in the 22.11 branch, where we leave `netdata` at the same version forever, but create a new `netdata_latest` package that just follows the latest upstream? (we would probably also need that alias on master for consistency, but both package names would just point to the same package there)
