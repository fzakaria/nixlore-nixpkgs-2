From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix ini generators
Date: Sun, 12 Sep 2021 23:36:46 +0000
Message-ID: <137471.r752227533@nixpkgs.nixlore.dev>
In-Reply-To: <137471@nixpkgs.nixlore.dev>
References: <137471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137471#pullrequestreview-752227533
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I thought about just converting derivations behind the curtain as you do in my original PR, but didn't know if we wanted a magical conversion happening out from under the user. I guess, since a plain derivation really doesn't make sense as a value here though, it makes perfect sense.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
