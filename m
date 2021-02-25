From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Thu, 25 Feb 2021 20:33:09 +0000
Message-ID: <113975.c786185318@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#issuecomment-786185318
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fair enough. But I don't think I have the permissions on this repository to remove you as a reviewer, unfortunately - are you able to remove yourself?

Also, for anyone else looking at this ticket (or you, if you're still around), would it be more acceptable if I used a patch from an NVidia dev? There is such a patch in the thread, though it's a smaller and less "nice" change (it doesn't utilize kvmalloc, just tweaks the `KMALLOC_LIMIT` preprocessor constant to equal `PAGE_SIZE`). The smaller change from the NVidia dev is apparently incorporated into driver series 460.x.
