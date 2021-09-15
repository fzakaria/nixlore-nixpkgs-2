From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 06:31:49 +0000
Message-ID: <127790.c919739012@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-919739012
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And we'd have to watch out for false positives, where a package was removed from CRAN, then the author fixes the package and it goes back up. With a daily update and automatic removal of lines from `default.nix`, we now have to go in and re-add all the overrides.

It's not obvious what the right approach is. But its probably time to move the discussion to a new place if you are actively working on it.
