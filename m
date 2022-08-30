From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 30 Aug 2022 14:34:32 +0000
Message-ID: <108598.c1231756149@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-1231756149
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into an issue with a game ([Encased](https://store.steampowered.com/app/921800/Encased_A_SciFi_PostApocalyptic_RPG/)) which was definitely working a month ago or so but which must have stopped working correctly after some past update, which took me here. (Side note: Wouldn't it be great to be able to unit-test games after every update?)

Big fan of the Nix philosophy, relatively still new to it (honeymoon stage of technological awe).

I could care less if Windows is supported. Linux should be the "native gaming OS", IMHO. It's high time that gaming didn't almost entirely depend on a proprietary OS to be fully realized. That's the current situation, but I expect that to change (hopefully the Steam Deck helps push that needle over).

So in theory, Nix could get us a deterministically-reliable gaming environment. So what inputs are out of its derivation's control that could still affect its ability to work correctly? The GPU driver(s)? The kernel version? Specific Proton versions? xorg vs wayland? glibc? (I had to throw shade at glibc, as it's been a pain lately, so it might as well be causing problems here too.) I doubt we could get individual games, or Steam itself, to "see" a different GPU driver than the OS itself does, but maybe it could require a certain Nvidia/Radeon driver or whatnot to be installed at the OS level. Does each game need to be a separate derivation, or could some have optional overlays? (flakes, etc.) (Is it even possible to install a game without the Steam client being involved?)

I feel gross resorting to the flatpak version (can I even install proton-GE to that, or is it completely sandboxed?) I do know the game runs fine on Steam Deck, however.

I'm glad that there are people here who care about both gaming and corralling the inherent nondeterminism in much of Linux.
