From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] imagemagick6: mark insecure
Date: Tue, 31 Jan 2023 03:26:05 +0000
Message-ID: <213597.c1409695167@nixpkgs.nixlore.dev>
In-Reply-To: <213597@nixpkgs.nixlore.dev>
References: <213597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213597#issuecomment-1409695167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I dislike about backporting this, is that this might break people's setups on the stable channel, without the package maintainers of derivations dependent on imagemagick6 having any time to react.

I guess it makes sense to wait a bit to give people the time to fix those packages on unstable and backport the fixes. There are only a handful of packages depending on imagemagick6 anyway.

> But I guess this is our normal process?

I honestly don't know but I think users on stable branches also deserve to be informed about vulnerabilities.
