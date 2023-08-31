From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux kernel updates 2023-08-30
Date: Thu, 31 Aug 2023 19:53:21 +0000
Message-ID: <252605.c1701695292@nixpkgs.nixlore.dev>
In-Reply-To: <252605@nixpkgs.nixlore.dev>
References: <252605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252605#issuecomment-1701695292
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the bump of linux-rt to 5.10.192, this fails the same way as 5.10.192 used to: https://github.com/NixOS/nixpkgs/pull/251929#issuecomment-1699817670

5.10.193 seems to have fixed this, at least I can't reproduce this anymore. For linux-rt we should just wait until 5.10.193 or later is available with rt patches.
