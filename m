From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable EFI stripping
Date: Sun, 24 Apr 2022 03:18:47 +0000
Message-ID: <169985.c1107697399@nixpkgs.nixlore.dev>
In-Reply-To: <169985@nixpkgs.nixlore.dev>
References: <169985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169985#issuecomment-1107697399
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate the linked issue and confirm that this patch fixes it. I also confirmed that the new not-stripped EFI executable is still bootable, at least by U-Boot 2022.04-rc4 on my machine.

Thanks for tracking down and fixing this. I wonder if it would be possible to cherry-pick this into the current `staging-next` PR (#169965) to get the fix out ASAP.
