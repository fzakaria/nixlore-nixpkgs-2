From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Wed, 06 Nov 2024 04:15:42 +0000
Message-ID: <257505.c2458692894@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2458692894
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remount workaround used to work for me on zfs 2.2, but sadly it no longer does on zfs 2.3rc2.

Upon bisecting, the commit that introduced this regression is: openzfs/zfs@34118eac06fba83
