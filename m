From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sat, 12 Jun 2021 10:35:21 +0000
Message-ID: <123401.c860034806@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-860034806
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased, and added a release note entry.
Not sure about adding `lib.warn` just yet. I would like to have a shorthand function for `lib.warn "linuxKernel_foo was removed, use linuxKernel.packages.foo"`, but not sure where to put it (in `all-packages`?). Would be good to have something more general there.

~~It currently fails to eval anyway, because somehow the 5.11 kernel got erased in the master branch?~~ <-- ah yes, its EOL right..
