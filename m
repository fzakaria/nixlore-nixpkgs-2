From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-directory: mark unbroken
Date: Wed, 20 Jul 2022 05:28:00 +0000
Message-ID: <182163.c1189844545@nixpkgs.nixlore.dev>
In-Reply-To: <182163@nixpkgs.nixlore.dev>
References: <182163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182163#issuecomment-1189844545
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Asking `ofborg` to build this likely won't work until re-running `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.  @luke-clifton could do that in this PR (which would be easier for us), or one of us would do it after merging into the `haskell-updates` branch (which is currently being tracked in https://github.com/NixOS/nixpkgs/pull/182019).

It is also possible this won't be possible to automatically backport (depending on how much `master` has differed from 22.05 by now).
