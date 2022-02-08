From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlgreet: 0.3 -> 2022-01-25
Date: Tue, 08 Feb 2022 23:11:10 +0000
Message-ID: <158535.c1033153528@nixpkgs.nixlore.dev>
In-Reply-To: <158535@nixpkgs.nixlore.dev>
References: <158535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158535#issuecomment-1033153528
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix :)

According to our guidelines (https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming) we should append `-unstable` to `pname` (not `version`) and the commit message should also use the date in the subject `wlgreet: 0.3 -> 2022-01-25`.

IMO it'd also be nice if you could include the PR's description in the commit message (the commit message should be the most important and GitHub can serve for discussions, etc. - plus if you put it in the commit message before opening the PR GitHub will insert the commit message's body for you).

Anyway, this is more of a nitpick (I'm not sure how strictly we enforce those rules) but it'd be nice if you could follow them in the future.

But other than that, consider this a +1 from me.
@luc65r are you also fine with this change?
