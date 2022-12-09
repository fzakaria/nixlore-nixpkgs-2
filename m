From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Fri, 09 Dec 2022 22:35:58 +0000
Message-ID: <166858.c1344853285@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1344853285
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I kinda word-salad'd that message.

To clarify: the KVM error appears to be caused by the OVMF option in the nixpkgs for "csmSupport" -- I previously worked around the KVM option in a different bit of lxd fuckery I have for my systems by using OVMF instead of OVMFFull from nixpkgs, however your recent PR to bump OVMF made it so that it seems to always be booting into an UEFI shell.
