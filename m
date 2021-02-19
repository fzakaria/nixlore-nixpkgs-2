From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Fri, 19 Feb 2021 00:59:11 +0000
Message-ID: <113021.c781739463@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-781739463
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nobody has any objections and since this does not have any maintainer (and before anyone asks, no I won't add myself, I just want fewer things to depend on python2), I'll merge this in a few days.

As for `-frecursive`: we didn't set the flag so far and @matthewbauer intended to enable the tests, so let's just keep that as is, actually enable the tests and hope for the best.
