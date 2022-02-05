From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sat, 05 Feb 2022 00:19:39 +0000
Message-ID: <157959.c1030457715@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030457715
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I have to agree that removing things hapazardly like that is not a good look. No warning, no grace period (even just one full release cycle).

How can I **rely** on Nixpkgs if things *just vanish*? If ~6 months ago a warning was explicitly placed, I would have had time to look and fix what I was using.

Instead, I had to scramble in two evenings to fixup what is might be the most important piece of software in my software stack.
