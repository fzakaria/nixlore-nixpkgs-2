From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Sun, 28 Nov 2021 13:22:36 +0000
Message-ID: <147639.c981084797@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-981084797
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this!

It looks like I had been beaten to it ( https://github.com/systemd/systemd/issues/19899 ) and something got merged just a couple of weeks ago to fix it, for what will be v250.

Unfortunately I don't think that's something they'd backport, so we're still stuck for stable release for a while -- I'm thinking the workaround you suggested while ugly might be something we can do waiting for the proper fix? Not sure honestly...
