From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Thu, 12 Jun 2025 09:51:11 +0000
Message-ID: <259641.c2965934678@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2965934678
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After updating this evening, after a reboot, I face an issue with Electron apps. When I launch it, I get a warning window saying something like "your system has an unsupported key ring, the database cannot be opened." And it points to this page : https;//www.electronjs.org/docs/latest/api/safe-storage#safestoragegetselectedstoragebackend-linux
> 
> ![Image](https://github.com/user-attachments/assets/c4dc17cc-9a26-4c5b-bfcc-b75bb4841921)
> 
> I reboot and switch back to my previous nixos build then.

Indeed, to solve the issue, I had to add --password-store=gnome-libsecret to the Exec line of my .desktop file.
Not very handy though...
Hopefully, this issue will be solved soon : https://github.com/electron/electron/issues/47436
