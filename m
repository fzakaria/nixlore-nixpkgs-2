From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Sun, 20 Dec 2020 16:26:43 +0000
Message-ID: <105049.c748629165@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-748629165
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this on NixOS, and verified it works correctly on Archlinux.

I still don't understand why it behaves the way it does (it seems we did properly patch all occurences this might touch).

This might require some deeper digging into the codebase, and adding some logs along the way to see what's going on.
