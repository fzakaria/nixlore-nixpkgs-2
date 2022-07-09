From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Sat, 09 Jul 2022 08:04:26 +0000
Message-ID: <178256.c1179500481@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179500481
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from the looks of what's said on discourse it doesn't happen with cross build and need a native environment so I'd need to setup a 32bit VM or something first...

Doing `nix-build . -A pkgsi686Linux.linux_5_15` on x86_64 machine is enough to trigger this issue.
