From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 15:19:25 +0000
Message-ID: <213871.c1434794327@nixpkgs.nixlore.dev>
In-Reply-To: <213871@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#issuecomment-1434794327
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To resolve the conflict, I rebased, then push force, this branch. However, locally `git log` shows
```
* 18d3eb52d0d (HEAD -> androidenv/fix-create-avd) androidenv: set config.allowUnfree = true for integration tests
* c313bbc03c5 androidenv: add shell-with-emulator.nix to have test and more examples
* 58fa0626e40 androidenv: fix problem with avdmanager when trying to create an avd
*   2f19ce62f8f (origin/master, origin/HEAD) Merge pull request #216781 from viraptor/fnc-darwin
```
but github shows a commit, [e70d685](https://github.com/NixOS/nixpkgs/pull/213871/commits/e70d685bfc26db1ec8e6abfd961e5facfb059602), that's not in my branch, locally! any idea?
