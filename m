From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vscode-extensions: upgrade in batch
Date: Thu, 04 May 2023 12:44:42 +0000
Message-ID: <223308.c1534714954@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308#issuecomment-1534714954
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if that constitutes an issue for that particular case but it is something to keep in mind to improve your batch.

This was a one-off where I went through all packages by hand, looking at the version number on the marketplace and updating if that was newer. I avoided some packages that looked more complicated, and removed or migrated packages that were unmaintained or gone. I probably won't do it again any time soon as it took quite a while.

It might have been more efficient to write a script, but <https://xkcd.com/1205/> and <https://xkcd.com/1319/>...
