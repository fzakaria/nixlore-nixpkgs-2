From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Wed, 17 Nov 2021 16:22:33 +0000
Message-ID: <145485.c971740491@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-971740491
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whining that they cannot use the latest kernel with ZFS.

tbh that's better than people whining about fs issues because NixOS didn't stop them from installing zfs with an incompatible kernel. Yes, it **may** be fine in most of the cases if only the compatible version-range has to be updated, but that's not always the case and we as a distro shouldn't make guarantees upstream can't make (yet). I have to admit that I didn't know of the overlay-approach you posted above, so I'd suggest we put this into the manual and point everyone to it if they're unhappy.
