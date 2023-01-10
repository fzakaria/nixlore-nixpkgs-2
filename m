From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnupg: 2.3.7 -> 2.4.0
Date: Tue, 10 Jan 2023 16:42:52 +0000
Message-ID: <207071.c1377548085@nixpkgs.nixlore.dev>
In-Reply-To: <207071@nixpkgs.nixlore.dev>
References: <207071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1377548085
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it seems to me that we're in the same position I already described [here](https://github.com/NixOS/nixpkgs/pull/145434#issuecomment-968173633) that nobody really cares about this package.

So I'd say, just drop 23, go with 24 and if and when a new LTS version releases, just stick to that, pointing to previous history of maintenance. If anything breaks, it breaks. I'm sure the people that decided that we shouldn't stick to the LTS release will take care of any issues.
