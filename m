From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Set CONFIG_NO_HZ_FULL=y.
Date: Sun, 30 Oct 2022 17:11:34 +0000
Message-ID: <198666.c1296305041@nixpkgs.nixlore.dev>
In-Reply-To: <198666@nixpkgs.nixlore.dev>
References: <198666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198666#issuecomment-1296305041
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention [this issue comment](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=804857#66) on the Debian tracker.
From my understanding, there is no expected performance overhead compared to `CONFIG_NO_HZ_IDLE=y`, which is already set.
