From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prowlarr: not working correctly without user
Date: Sat, 18 Mar 2023 11:45:59 +0000
Message-ID: <155475.c1474823691@nixpkgs.nixlore.dev>
In-Reply-To: <155475@nixpkgs.nixlore.dev>
References: <155475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155475#issuecomment-1474823691
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a good fix. It should be added to the NixOS module.
> 
> @hacker1024 Is this still an issue on current 22.11/nixos-unstable? I am willing to contribute the fix to the module, however:
> 
>     1. From what I remember, I was never able to reproduce this consistently (prowlarr would fail on my server, but work on my personal workstation)
> 
>     2. There's a NixOS test for prowlarr and it passes, so it doesn't help us verify that the issue would be fixed by this.

It definitely does happen on nixos-unstable, though indeed inconsistently - I only faced this issue after my server's last monthly upgrade, though Prowlarr had been running just fine for months!
