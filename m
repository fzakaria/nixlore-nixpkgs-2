From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Tue, 09 Feb 2021 19:15:08 +0000
Message-ID: <111802.c776175762@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#issuecomment-776175762
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like `[` is not in path in the chroot.

Thank you for testing this. When I tried it on my machine and it worked, I presumed it meant that the executable came from outside of the chroot.

I guess it must just have been that my test system had `[` on the inside as well. I'll have to think some more about this.
