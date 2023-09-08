From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't boot with kernel 6.1.43
Date: Fri, 08 Sep 2023 22:39:12 +0000
Message-ID: <247942.c1712303875@nixpkgs.nixlore.dev>
In-Reply-To: <247942@nixpkgs.nixlore.dev>
References: <247942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247942#issuecomment-1712303875
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I had the same problem. I was trying to update my system and it always hung at initializing amdgpu and then went to a black screen.

As you mentioned I just added the line
```
boot.kernelPackages = pkgs.linuxPackages_latest
```
and it booted up fine. Tried playing a game and basic stuff and it seems to work great!
Was looking all over this repo for this. Thank you!
