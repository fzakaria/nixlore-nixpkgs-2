From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages: bump default 5.10 -> 5.15
Date: Sun, 13 Feb 2022 22:23:45 +0000
Message-ID: <158919.c1038455472@nixpkgs.nixlore.dev>
In-Reply-To: <158919@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919#issuecomment-1038455472
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look at the failing test, didn't see anything obvious (or I missed it). As `nfs` tests share code but only `3` breaks seems like it it is the kernel itself and not the test or an outdated dep.
