From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.0 -> 1.6.1
Date: Fri, 09 Dec 2022 03:09:16 +0000
Message-ID: <203918.c1343785645@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918#issuecomment-1343785645
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Apologies for taking so long to get back to you on this.

The fix for this issue is #204877, but notice that it's not really... a fix. The reality is that this situation is very annoying to deal with, and it doesn't seem like this is common enough within the packages we ship (at least, not yet...) to come up with a convoluted solution, when, like in this case, workarounds exist.

Patching out `electron-notarize ` and `mongodb-js-precommit` should do the trick, presumably without leading to anything breaking.
