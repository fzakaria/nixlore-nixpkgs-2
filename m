From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 21 Nov 2024 20:33:38 +0000
Message-ID: <188086.c2492249224@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2492249224
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Self-built and system-wide extensions are what's missing from chromium on NixOS right now because NixOS doesn't support the /usr/share/chromium/extensions directory.

Do you have any references for the layout of the directory? Prior to my previous post I've tried allocating a symlink containing noscript (unpacked and the zip) at `/usr/.../extensions` using `systemd.tmpfiles.settings` (which a niche NixOS module could do as well, however ugly and unconventional that might be) but chromium didn't pick that up
