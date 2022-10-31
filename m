From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Mon, 31 Oct 2022 08:14:34 +0000
Message-ID: <171297.c1296742963@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1296742963
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue on a x86_64 system, restarting `systemd-binfmt.service`  fixes the issue.  `armv7-linux` was already into `boot.binfmt.emulatedSystems` in the previous system generation.
