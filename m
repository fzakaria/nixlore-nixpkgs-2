From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud24: init at 24.0.0
Date: Mon, 16 May 2022 01:32:03 +0000
Message-ID: <171736.c1127123716@nixpkgs.nixlore.dev>
In-Reply-To: <171736@nixpkgs.nixlore.dev>
References: <171736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171736#issuecomment-1127123716
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An eval-warning for Nextcloud 23 would be now needed. I'm happy to implement this, but I won't make it before the weekend.

@Ma27, I am unclear on the reason for the eval-warning, but if you mean the one for nextcloud21 in [`default.nix`](https://github.com/arnottcr/nixpkgs/blob/nextcloud/pkgs/servers/nextcloud/default.nix#L36), that is there due to end of life. As such, @aidalgol is correct in stating that you meant 22, not 32, but even then 22 is not yet eol, see the [upstream support matrix](https://github.com/nextcloud/server/wiki/Maintenance-and-Release-Schedule). I would rather wait until july to execute that change.
