From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GRUB to address recent CVE-2020-10713 BootHole security vulnerability (and more) - 29 Jul 2020
Date: Sat, 01 Aug 2020 18:25:19 +0000
Message-ID: <94224.c667569979@nixpkgs.nixlore.dev>
In-Reply-To: <94224@nixpkgs.nixlore.dev>
References: <94224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94224#issuecomment-667569979
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although maybe not as important as for systems where SecureBoot works, please be aware that CVE-2020-10713 isn't the only vulnerability that has been fixed.

Also, I noticed that [debian fixed a regression in grub](https://security-tracker.debian.org/tracker/DSA-4735-2) because

> The update for grub2 released as DSA 4735-1 caused a boot-regression
when chainloading another bootlaoder and breaking notably dual-boot with
Windows. Updated grub2 packages are now available to correct this issue.

although it might not be the same issue as Red Hat's (which [seems to have been now fixed](https://bugzilla.redhat.com/show_bug.cgi?id=1861977#c57)).
