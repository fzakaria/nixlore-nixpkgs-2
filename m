From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Add dell drivers on 5.12+
Date: Wed, 07 Jul 2021 09:18:56 +0000
Message-ID: <127917.c875439685@nixpkgs.nixlore.dev>
In-Reply-To: <127917@nixpkgs.nixlore.dev>
References: <127917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127917#issuecomment-875439685
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit that introduces the config option back in February: <https://github.com/torvalds/linux/commit/f1e1ea516721d1ea0b21327ff9e6cb2c2bb86e28> (Which was indeed part of 5.12)
Link to Arch config line: <https://github.com/archlinux/svntogit-packages/blob/ec9e9a4219fe221dec93fa16fddbe44a34933d8d/trunk/config#L8238>. (Introduced with the update to kernel version 5.12)

There's no maintainer field but I'm pinging @Mic92 as they were the last person to merge anything that touches generic.nix.
