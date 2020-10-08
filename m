From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to use free memtest86+ with systemd-boot
Date: Thu, 08 Oct 2020 13:01:11 +0000
Message-ID: <100014.c705551641@nixpkgs.nixlore.dev>
In-Reply-To: <100014@nixpkgs.nixlore.dev>
References: <100014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100014#issuecomment-705551641
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

memtest86+ doesn't support UEFI. systemd-boot is UEFI boot manager even on BIOS systems and as such cannot boot 16-bit programs. I don't think there is anything that could be done about this issue.
