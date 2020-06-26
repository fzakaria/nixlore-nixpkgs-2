From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsd: symlink conf file to /etc/nsd
Date: Fri, 26 Jun 2020 08:05:12 +0000
Message-ID: <91514.c650043789@nixpkgs.nixlore.dev>
In-Reply-To: <91514@nixpkgs.nixlore.dev>
References: <91514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91514#issuecomment-650043789
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! I did not think about `nsd-control`.

Ok, sounds good. ~We're already symlinking the zones files to `/etc/nsd/` anyways.~ EDIT: my bad, it's a mutable file, it's part of the statedir ofc.

>  Just let me know if you are going to do the change or if I should do it.

I won't be available until tonight (CEST time). If you can do it earlier, be my guest, I'll be happy to review it. If you go ahead, it'll probably a good idea to cherry-pick 9501883 at the same time.

I'm using NSD on my router, needless to say the current un-cached situation is a bit annoying to me, I'd like to fix that pretty quick!
