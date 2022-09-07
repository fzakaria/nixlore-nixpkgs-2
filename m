From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.open segfaults
Date: Wed, 07 Sep 2022 14:49:05 +0000
Message-ID: <190111.c1239494053@nixpkgs.nixlore.dev>
In-Reply-To: <190111@nixpkgs.nixlore.dev>
References: <190111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190111#issuecomment-1239494053
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling compression for `nvidia` drivers doesn’t fix the issue: TTY now works, but X is still broken (either black screen or freezes on startup) with sole line
```
Sep 07 17:40:59 think kernel: NVRM objClInitPcieChipset: *** Chipset Setup Function Error!
```
showing up in dmesg
