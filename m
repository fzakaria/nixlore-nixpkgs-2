From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.09] chromium: Backport various patches from nixos-unstable
Date: Sun, 03 Jan 2021 17:24:40 +0000
Message-ID: <108231.c753649418@nixpkgs.nixlore.dev>
In-Reply-To: <108231@nixpkgs.nixlore.dev>
References: <108231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108231#issuecomment-753649418
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM test was fine so I'll go ahead and hope for the best :)

> chromium seems to have failed to build thanks to a lack of space, but I have sufficient space in my disk thinking.

Could be due to `/tmp` being too small or running out of inodes.
