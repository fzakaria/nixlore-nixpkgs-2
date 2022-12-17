From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 19:22:58 +0000
Message-ID: <172820.c1356402921@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356402921
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks, i'll try that !
blacklistPredicate is a list of derivation right ?

@samueldr those are already present in linux-firmware but they need a patched version to work with the card in the razer blade 14.

if you look at their sha256 you'll see they aren't the same :)

if i boot on the archiso without them the wifi card just isn't detected.
if i add just that board-2.bin in hw2.0 and 2.1 the wifi card is detected and usable.
if you turn them into .xz, it isn't detected again and you can see in dmesg that the kernel can't find board-2.bin.

no idea how that really works, but as long as i can just make it work on nixos i'll be happy.
if you can make a tldr of why the .xz version isn't found, i'd be glad to know though !
