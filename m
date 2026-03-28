From: "herbslice" <herbslice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Wallet in Plasma Graphical ISO obstructs wireless setup
Date: Sat, 28 Mar 2026 18:20:03 +0000
Message-ID: <219346.c4148561354@nixpkgs.nixlore.dev>
In-Reply-To: <219346@nixpkgs.nixlore.dev>
References: <219346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219346#issuecomment-4148561354
X-GitHub-Login: herbslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had this same issue. Both the blowfish and PGP wallet options did not work. Is there a community-preferred style for the fix? Looking at:
1 - Disable KWallet in Live Session
2 - Store secrets in the NetworkManager connection file

This is how the Kubuntu Live Installer fixes the same problem
