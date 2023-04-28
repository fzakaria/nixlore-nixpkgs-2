From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Fri, 28 Apr 2023 20:35:06 +0000
Message-ID: <227165.c1528064537@nixpkgs.nixlore.dev>
In-Reply-To: <227165@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#issuecomment-1528064537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while ago I stumbled upon this: https://lwn.net/Articles/154602/
There's some back and forth in the comments, but I'd like to highlight one thing: _intent_ seems to matter when doing that and right now we're patching the kernel to get it to work with a kernel module that has a license being incompatible to GPL.

Of course, I'm not a lawyer and my interpretation may be wrong, however I'm pretty sure that if we're doing something we're not legally not allowed to, things can become nasty pretty quickly. Hence I'd advice to seek legal advice first.

If @armijnhemel has some time right now, they could help out for instance.
