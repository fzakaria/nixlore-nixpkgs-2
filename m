From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Wed, 03 May 2023 15:58:37 +0000
Message-ID: <195777.c1533300735@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1533300735
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing that often my ethernet are getting stuck configuring, even on seemingly healthy, non-squeaky systems.

One of my "laptop servers" right now is actually failing wait-online as well, and its failing because the ethernet device gets stuck configuring.

Sure smells like something is amiss, though maybe it's how I configure the interfaces manually? Not sure.
