From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Sat, 08 Mar 2025 01:55:22 +0000
Message-ID: <206378.c2707889523@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2707889523
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I also have a similar issue, however, I am running Lost Era, a 1.7.10 mod pack. I'm not using any fancy flakes or anything, just a regular addition to my home-manager packages. 24.11 branch.

What I noticed, is that it works the first time. Then I quit and leave my PC, and come back later. I will launch Minecraft again, and my audio will crash on my whole desktop, and restart. I am using KDE, and all my audio outputs disappear except for the dummy output. Sometimes the outputs come back, but no sound is audible even when I restart the plasma environment. The only thing that fixes it is rebooting, after which sound works normally.

Can anyone else confirm their audio is working after a clean reboot, at least on 1.7.10?

This may be Minecraft version specific, since newer versions of Minecraft handle native libraries differently. @Scrumplex [I found this](https://github.com/PrismLauncher/PrismLauncher/issues/513),  is it possibly related?

I am not really using the system openal for anything so it's fine for me to disable it, but crashing the entire audio system seems a bit unintended lol.

Sorry if this turns out to be unrelated
