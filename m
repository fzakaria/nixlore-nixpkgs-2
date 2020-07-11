From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: install udev rules for HID controllers
Date: Sat, 11 Jul 2020 02:35:08 +0000
Message-ID: <92854.c656971305@nixpkgs.nixlore.dev>
In-Reply-To: <92854@nixpkgs.nixlore.dev>
References: <92854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92854#issuecomment-656971305
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm. I’m not sure to understand completely the SConscript (still in my wake up process): should it work on NixOS? Is it possible for it to work on *every* distro? As for the `postInstall` thing and the path, I’ve taken inspiration from the `openocd` derivation:

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/development/tools/misc/openocd/default.nix#L46-L54

Do you want I add a comment to state it is a workaround until upstream has been fixed?
