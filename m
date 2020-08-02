From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GRUB to address recent CVE-2020-10713 BootHole security vulnerability (and more) - 29 Jul 2020
Date: Sun, 02 Aug 2020 14:30:36 +0000
Message-ID: <94224.c667681213@nixpkgs.nixlore.dev>
In-Reply-To: <94224@nixpkgs.nixlore.dev>
References: <94224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94224#issuecomment-667681213
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although maybe not as important as for systems where SecureBoot works, please be aware that CVE-2020-10713 isn't the only vulnerability that has been fixed.

The rest of the issues are also only meaningful to exploit on computers with Secure Boot enabled. Without Secure Boot an attacker could easily substitute the boot loader with their code instead of bothering with exploiting vulnerabilities within GRUB.
