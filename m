From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Thu, 28 Mar 2024 01:42:06 +0000
Message-ID: <250003.c2024248597@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-2024248597
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@preisi Sorry for taking a while to get back to you.

> It seems that mounting the /boot partition is the problem

The `/boot` partition is not something stage 1 handles. If that's causing delays, it's during stage 2, and it's a separate issue.
