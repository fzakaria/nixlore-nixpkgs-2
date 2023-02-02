From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux segfault when trying to share screen on Wayland
Date: Thu, 02 Feb 2023 10:44:12 +0000
Message-ID: <213058.c1413532710@nixpkgs.nixlore.dev>
In-Reply-To: <213058@nixpkgs.nixlore.dev>
References: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058#issuecomment-1413532710
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess... I'm on nixpkgs-unstable and I update pretty frequently. I can check that if Ill find a moment.

It's also possible it just seg faulted before it found it (I did simple parsing to extract all .so names it looked for and all names it found and did a diff to see what was never found, rather than doing something more context-aware)

I'll look some more sometime in the next week and see if I can replicate the issue in a VM (and if not maybe it has something to do with AMD hardware acceleration)
