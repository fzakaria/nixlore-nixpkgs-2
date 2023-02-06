From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Mon, 06 Feb 2023 16:06:32 +0000
Message-ID: <209192.c1419331826@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-1419331826
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to have support for extensions like the ZFS one from https://github.com/45Drives/cockpit-zfs-manager

That's another package. Should be trivial to implement because this package looks for extensions in `/run/current-system/sw/share/cockpit` (TL;DR you can install with using  `environment.systemPackages`), but I think the scope of this PR is already very large, and those extensions should be introduced as follow-up PRs.

BTW the same primitives required for extension support are also required for the core features to work.
