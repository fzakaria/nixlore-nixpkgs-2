From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use different repo for ankisyncd
Date: Sat, 26 Dec 2020 21:54:35 +0000
Message-ID: <107526.c751399908@nixpkgs.nixlore.dev>
In-Reply-To: <107526@nixpkgs.nixlore.dev>
References: <107526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107526#issuecomment-751399908
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the maintainer goes over the history of the repo and its connection to the original from dsnopek, and the fork from tsudoku in [this comment](https://github.com/ankicommunity/anki-sync-server/issues/33#issuecomment-711421178).

The lack of a tag isn't a deal breaker, since we can use a specific commit hash instead, but it does make it more difficult to know when a particular branch is considered to be in a working state. Do you know if there is process here? (e.g. master should always be working). If they are planning to start tagging releases, then it might make sense to just wait for that.

The only other issue I see is testing to make sure everything still works when switching to the new repository. Someone would have to test it out a bit.
