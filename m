From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Tue, 22 Aug 2023 19:46:41 +0000
Message-ID: <208037.c1688827574@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1688827574
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a reason for me, to stop all further to-linux-migration now - a precondition was snap-shot-able filesystem. A BIG PITA.

Apologies for that, but I don't advise to go for ZFS for such things. It's mostly a server filesystem, not really a laptop/desktop one.

Consider Btrfs or XFS, or bcachefs if you are not afraid of experimental.
