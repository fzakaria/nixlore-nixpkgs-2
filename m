From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Sat, 30 Sep 2023 20:22:55 +0000
Message-ID: <243242.c1741852248@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1741852248
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `-static-pie` support on the gcc side is as simple as passing those flags to the linker. Some more work is probably needed in glibc to support it, but that is not relevant to systemd.

In fact, someone submitted a patch to gcc to add `-static-pie` support on ARM, but it was ignored: https://patchwork.ozlabs.org/project/gcc/patch/c7dc02a4-5fc1-956b-6d89-6c09a1a48b5a@gmail.com/
