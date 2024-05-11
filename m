From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 11 May 2024 09:37:06 +0000
Message-ID: <251687.c2105654221@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-2105654221
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for lack of activity.
I've rebased + updated to 2024.3.0, they changed their build again (but I guess it's an improvement, they're not keeping all historical onlyoffice builds in their source tree anymore -- I'm using the binaries they provide instead of rebuilding it but it should be possible to rebuild it if we really want; I'm not going down this hole)

I've fixed also a few issues that were pointed out and tests; I'm still not very happy with this nginx config so I'll probably try to add a few bits from the advanced config as time permits but this appears to work.

I kept the commits as is and added more for easier review, but I guess at some point we might want to cut the work somewhere and say let's merge this. If there's no other obvious problem I'll tidy up the git history once 24.05 has branched out so we can merge this early next cycle.
