From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Mon, 19 Jul 2021 19:41:40 +0000
Message-ID: <108598.c882809116@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-882809116
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had mixed success with NixOS + Steam + Proton lately. At one time everything worked perfectly, and at some point after doing `nixos-rebuild` I imagine something got updated and things started to break. Of course, Steam could have updated and broken things too, but shouldn't that only be the case for newer proton version?

I am on the unstable channel, running NixOS 21.11 and AMD mesa version 21.1.4. I am on Wayland with Sway as my compositor. I've tried every proton version and a few GE versions up to the latest one. Really not sure what's going wrong.

When things break, I constantly get errors like 'DX11 feature level 10.0 is required to run the engine' (Days Gone) or 'Support for DirectX 10 has ended' (Warframe). I have an AMD 6900XT and so clearly something is going wrong between NixOS, Proton and the game.

Is there a general consensus on the health of steam in NixOS? At the time of writing, my games have stopped working more often than not which is a shame. I don't have much time to tinker at the moment but it's always a shame when I try to boot up something that used to work only for me to get errors with DirectX for some reason.
