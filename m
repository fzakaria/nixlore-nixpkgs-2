From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extlinux-conf-builder: specialisations entries
Date: Sun, 31 Mar 2024 22:23:47 +0000
Message-ID: <154952.c2028931998@nixpkgs.nixlore.dev>
In-Reply-To: <154952@nixpkgs.nixlore.dev>
References: <154952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154952#issuecomment-2028931998
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to merge this, but I suppose it could have tiny consequences if someone had:

1. specialisations enabled, albeit never bootable directly
2. hardware automation for manually entering key-presses into early boot to blindly boot into an old generation.

This seems unlikely, and thus relatively safe to merge, but I don't want to self-merge it.
