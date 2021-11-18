From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Thu, 18 Nov 2021 09:39:34 +0000
Message-ID: <146384.c972696069@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-972696069
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be a known issue (https://lore.kernel.org/linux-bcache/7485d9b0-80f4-4fff-5a0c-6dd0c35ff91b@suse.de/T/, https://www.reddit.com/r/archlinux/comments/qutbsz/anyone_facing_bcache_corruption_on_linux_515/) that will be fixed in next kernel stable.
