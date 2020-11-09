From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Mon, 09 Nov 2020 12:55:31 +0000
Message-ID: <102946.c723995164@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-723995164
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth that's from the current latest `nixos-unstable` channel, which doesn't include the change. I'd have tested this change on my fork, but I didn't merge it since it seems it'd cause tons of rebuilds :/.

I also noticed that manually setting a certain time or using a different time zone, keeps reverting me back to the old time zone.
