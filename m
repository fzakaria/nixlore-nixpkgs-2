From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfsutil Python module can't be imported
Date: Wed, 07 Dec 2022 00:12:23 +0000
Message-ID: <204672.c1340186494@nixpkgs.nixlore.dev>
In-Reply-To: <204672@nixpkgs.nixlore.dev>
References: <204672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204672#issuecomment-1340186494
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I screwed up testing this. btrfs-progs doesn't propagate python, so I was using my system (non-NixOS) Python installation without noticing. 

https://github.com/NixOS/nixpkgs/pull/204884 should fix it.
