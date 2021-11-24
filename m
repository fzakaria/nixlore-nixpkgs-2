From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Wed, 24 Nov 2021 02:44:10 +0000
Message-ID: <147075.c977446705@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-977446705
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just downloaded a fresh copy of the installer iso (it's smaller than the one I was using, but I verified the hash on download), and then I re-installed from scratch using the same config here (which brings me to 21.05), and steam doesn't build.

I then switched to the nixos-unstable channel, and updated without steam, rebooted and ran nix-info -m, and I'm on the same channel and commit.

Then I tried to enable steam yet again, and I have the exact same failure.  This is the pastebin:
https://pastebin.com/M0z5UB1F
