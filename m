From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: fix build
Date: Wed, 21 Jul 2021 19:23:00 +0000
Message-ID: <130888.c884436195@nixpkgs.nixlore.dev>
In-Reply-To: <130888@nixpkgs.nixlore.dev>
References: <130888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130888#issuecomment-884436195
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick fix, @ajs124 !

* Tested successfully, with an iaxmodem (inside virtualbox): sending and receiving faxes works fine.
* Not tested with real hardware modem, but I guess libtiff problems would show up irrespective of the modem.
* I can't find a patch by another distribution that could be used in place of the patch file.  So this is the best we can do.

I approve this pull request and recommend merging it.
