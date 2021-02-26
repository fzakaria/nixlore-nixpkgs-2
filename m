From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Fri, 26 Feb 2021 06:14:53 +0000
Message-ID: <113975.c786437601@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#issuecomment-786437601
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: making a PR directly to release-20.09 because master has version 260.x of the nvidia drivers, which don't need this patch.

Thank you for this PR! If this issue is fixed in newer NVIDIA drivers, I would be much in favor of backporting drivers from master to release-20.09. The NVIDIA drivers are relatively self-contained, we wouldn't use patches that NVIDIA didn't vouch for, and as a bonus 20.09 would add better support for new Ampere GPUs.
