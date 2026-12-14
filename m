From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Mon, 14 Dec 2026 00:02:57 +0000
Message-ID: <495581.c7683110750@nixpkgs.nixlore.dev>
In-Reply-To: <495581@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#issuecomment-7683110750
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's nice but still wouldn't address the more pressing issue of making machines unbootable by default should they experience a sudden power loss (i.e. a desktop), which doesn't align with the behavior observed in ZFS "native" platforms.

IIUC what you're saying, that's not an issue. The export/import dance is only required if there's a host-id mismatch. So an unclean shutdown doesn't matter.
