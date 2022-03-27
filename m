From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 14:20:42 +0000
Message-ID: <164982.c1079941548@nixpkgs.nixlore.dev>
In-Reply-To: <164982@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#issuecomment-1079941548
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are the versions not named 2 and 3

Because the version history of this project moves *extremely* slowly. Version 2 became obsolete many years ago, but version 3 is still officially a beta and there won't be a version 4 for at least another decade. For all practical purposes, version 3 is the only version and always will be, so putting the version number in the package name is inconvenient and serves no useful purpose.

> why do we need both?

I tried to explain this in the MR description. It's necessary to have access to a copy of version 2 in order to check old source code while porting it to version 3, but it's not used for any other reason since version 2 became obsolete many years ago.
