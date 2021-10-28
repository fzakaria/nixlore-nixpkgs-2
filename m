From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Thu, 28 Oct 2021 19:30:48 +0000
Message-ID: <131843.c954138452@nixpkgs.nixlore.dev>
In-Reply-To: <131843@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#issuecomment-954138452
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 yes, absolutely. Feel free to merge it, I haven't changed my mind. I just seem to be way too incompetent to remember to finally merge this PR... :o (sorry, again, @andresilva - I'm still adjusting to working full-time and getting around to my backlog of TODOs).

With https://github.com/signalapp/better-sqlite3/pull/3 finally merged we hopefully shouldn't need the `LD_PRELOAD` hack for long anyway.
