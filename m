From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Fri, 28 Jul 2023 20:33:30 +0000
Message-ID: <213122.c1656303214@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1656303214
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hughobrien The fix was backported in 253.2 I believe.

Also note that the issue was with systemd *initrd* not systemd-boot.
