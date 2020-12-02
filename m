From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Wed, 02 Dec 2020 13:05:58 +0000
Message-ID: <104684.c737218482@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#issuecomment-737218482
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How did you trigger this?
> 
> I did `nixpkgs-review pr 104684`, `cd nixpkgs` and run `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/kde-frameworks/`.
> 
> > What's the content of your fetch.sh in pkgs/development/libraries/kde-framework?
> 
> ```
> WGET_ARGS=(https://download.kde.org/stable/frameworks/5.73/)
> ```
> 
> Could it be that I am using wget2?

I did exactly the same and it works for me. My `wget --version` is 1.20.3. `which wget` is `/run/current-system/sw/bin/wget` which links to `/nix/store/s9mf59032b6nyd3bff3rp27zh439k7a4-wget-1.20.3/bin/wget`
