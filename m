From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Sun, 09 Jul 2023 20:43:16 +0000
Message-ID: <233031.c1627820018@nixpkgs.nixlore.dev>
In-Reply-To: <233031@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#issuecomment-1627820018
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the basics of this are working! `nut-scanner` worked after changing permissions on the USB device (probably would have worked as root). I was able to set up a connection to my UPS and query the status and initiate a self-test. Thanks again for this work.

Does this upgrade warrant a release notes entry?
