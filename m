From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Mon, 07 Feb 2022 03:46:31 +0000
Message-ID: <157959.c1031043495@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1031043495
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then again, the average user will probably do something like, "Why am I getting a python is deprecation error, when I'm not using it?"

I get the `Package cl is deprecated` every single day I launch my Emacs :)

Maybe a message like "python 2 is deprecated" gets hit by an average user, and it goes reported to a superior instance, like the local sysadmin that will investigate this.

About this, it will be useful some sort of backtrace of this warning - IIRC `nix` has something like `why-depends` subcommand.
