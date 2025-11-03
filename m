From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Mon, 03 Nov 2025 22:17:23 +0000
Message-ID: <154737.c3482825850@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-3482825850
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently set up two beelink mini pc's with built-in wireless cards using [facter](https://github.com/nix-community/nixos-facter) and noticed that I run into this wait time for them without any explicit wlo1 configuration. I've worked around it by just removing the wireless entries from facter.json for now, as I don't need wireless, but I guess this feature will help here as well. Just noting in case anyone else has run into it from this angle yet. I'll hopefully have time to try #360092 to see if it addresses it.
