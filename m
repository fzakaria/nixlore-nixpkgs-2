From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Download for oraclejdk8 fails
Date: Tue, 27 Sep 2022 18:21:50 +0000
Message-ID: <193053.c1259886959@nixpkgs.nixlore.dev>
In-Reply-To: <193053@nixpkgs.nixlore.dev>
References: <193053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193053#issuecomment-1259886959
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say that updating the package to the latest patch level (which should be freely available without an Oracle account) would save some trouble for whoever is trying to build the dependent packages.

I don't know the exact policy for tagging these issues, but this out-of-date download link is not merely making you build an outdated package, it's blocking your build process (which is OK for my case, but a little bit less desirable if part of an auto-upgrade process on a remote production machine).

Lastly, I don't want to sound like the lazy/radical one here, but I just wanted to carry out some quick work on Processing for a friend, not open an account with Oracle.

P.S. Someone should really update the Processing package, _that_ is outdated.
