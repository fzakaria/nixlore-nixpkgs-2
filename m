From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Mon, 24 Oct 2022 02:07:03 +0000
Message-ID: <195843.c1288308359@nixpkgs.nixlore.dev>
In-Reply-To: <195843@nixpkgs.nixlore.dev>
References: <195843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195843#issuecomment-1288308359
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ThoFrank as a heads up, backports for version upgrades just to support `linuxPackages_latest` typically do not get accepted from what I have seen.
> 
> Example: #120655

They typically are for the nvidia drivers, see e.g. #176083, and y'know, the issue that spawned this PR: https://github.com/NixOS/nixpkgs/issues/195654#issuecomment-1276245734. I find it surprising that your PR wasn't accepted back then, the last handful I've seen were.

At the very least @jonringer will recommend a backport every time this happens (roughly every 2 months IME, we've had a good run this time), and the kernel compatibility patches for older versions are rejected.

A proper policy on the topic would make sense, but maintainer's discretion has served well enough so far. I can see it being potentially problematic for CUDA users, though, since nobody interested in updating these drivers tests that.
