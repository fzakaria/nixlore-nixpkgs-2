From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Fri, 23 Oct 2020 12:12:37 +0000
Message-ID: <100281.c715304274@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-715304274
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir just mentioned on irc it seems to be related to the recent systemd change.

>   with the recent systemd upgrade we have a inode limit on /tmp which I hit when building 2+ firefox instances at the same time..

I encountered the issue doing a `nixos-rebuild switch`.
