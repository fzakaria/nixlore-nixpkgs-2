From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable redundant scheduler
Date: Tue, 05 Sep 2023 00:46:42 +0000
Message-ID: <250308.c1705801751@nixpkgs.nixlore.dev>
In-Reply-To: <250308@nixpkgs.nixlore.dev>
References: <250308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250308#issuecomment-1705801751
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same person did claim that this should not be necessary anymore: https://github.com/openzfs/zfs/pull/9609#issuecomment-557325590
> These days deadline, mq-deadline, noop, and none all perform well with ZFS, and users should not need to change the scheduler.

On the other hand, this doesn't appear to be always true in practice, and setting the default to `none` probably doesn't hurt. I just wanted to document upstream's advice.
