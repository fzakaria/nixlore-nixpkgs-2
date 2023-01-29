From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Sun, 29 Jan 2023 04:15:43 +0000
Message-ID: <213122.c1407557245@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1407557245
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime, adding the `"x-systemd.after=local-fs-pre.target"` option to your root fs would also fix it.

Can confirm that this works for my usecase as well!

Either way, great to see that there is already progress and knowledge about this issue. I figured I was dealing with something way too niche, but I'm happy to see otherwise.
