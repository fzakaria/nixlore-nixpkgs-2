From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver module: Make user-provided config render after default config
Date: Sun, 10 Dec 2023 01:19:30 +0000
Message-ID: <127848.c1848805945@nixpkgs.nixlore.dev>
In-Reply-To: <127848@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848#issuecomment-1848805945
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I'm currently getting a coredump after the latest rebase, hold off merging until that's cleared.

Ah, fixed. With the rename I had to rename the variable `$xkbDir` -> `$dir`.
