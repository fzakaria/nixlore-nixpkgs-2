From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Mon, 15 Feb 2021 17:15:15 +0000
Message-ID: <113177.c779356485@nixpkgs.nixlore.dev>
In-Reply-To: <113177@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#issuecomment-779356485
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to suggest to create a `desktopItem` as it's a GUI tool. Not a blocker though.

Yes, this should exist.  Added, thanks!

> The last release was made over 15 years ago. Very interesting that it's still compiling :smile:

C and Tcl software sure has good longevity :).

Changes and lint addressed, and I also switched to using `installFlags` rather than a custom `installPhase`.
