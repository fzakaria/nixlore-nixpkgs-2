From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Sun, 07 Mar 2021 00:03:52 +0000
Message-ID: <113975.c792125527@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#issuecomment-792125527
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk Thanks for taking a look! I didn't realize it was "OK" to bump the driver version in a stable branch, but if you think that's better, I'm fine with that of course.

However, upgrading to a new driver version seems more likely to cause subtle issues with other software than simply applying a patch, so I'll leave it to the experts to actually carry that out... For myself, I'm happy to just run this patch on my machine until the next NixOS stable version comes out, hopefully in a couple months. (BTW, I haven't seen a crash in over two weeks after applying this patch.)

Closing the PR for now.
