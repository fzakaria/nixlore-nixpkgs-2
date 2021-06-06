From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Sun, 06 Jun 2021 01:04:13 +0000
Message-ID: <125730.c855318670@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-855318670
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they must have updated the tag. Fedora is the only other distro I can find that has updated to 2.5, and [their hash](https://src.fedoraproject.org/rpms/arm-trusted-firmware/blob/rawhide/f/sources) doesn't match either. Unfortunately, I don't have a copy of the old version, so I can't check what changed.

I'm running 2021.04 on my RockPro64 and haven't run into this bug. Is there some specific configuration that triggers it? U-Boot is installed to the eMMC in my case.
