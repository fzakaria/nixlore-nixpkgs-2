From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.debugpy: gate attach support by gdb support
Date: Mon, 06 Feb 2023 15:11:45 +0000
Message-ID: <211880.c1419239984@nixpkgs.nixlore.dev>
In-Reply-To: <211880@nixpkgs.nixlore.dev>
References: <211880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211880#issuecomment-1419239984
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WeetHet Oh this seems to be a problem on all platforms right now, including Linux: https://hydra.nixos.org/build/207523639/nixlog/3. This should be fixed once the changes in https://github.com/NixOS/nixpkgs/pull/210480 make it into master.

Also did you try building through `nixpkgs-review`? That would also pull in the latest changes from master, but building directly from the commit in this PR should work (assuming there's no other problems with the m1 build)
