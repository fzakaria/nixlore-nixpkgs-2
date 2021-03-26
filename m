From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Fri, 26 Mar 2021 08:42:17 +0000
Message-ID: <117669.c808042091@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-808042091
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that grub doesn't have the following patch to detect vda* drives: https://salsa.debian.org/grub-team/grub-legacy/raw/1dad5507d74ef97fdd3c6cf2a028084f6f2850c3/debian/patches/grub-install_xvd.patch

Is there a way for your to update grub on those machines before infecting?
