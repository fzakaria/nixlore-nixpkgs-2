From: "senpro-ingwersenk" <senpro-ingwersenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Mon, 21 Jul 2025 08:01:08 +0000
Message-ID: <260754.c3095647943@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3095647943
X-GitHub-Login: senpro-ingwersenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well flake can simply import the `configuration.nix`, (...)

Oh! That's really neat! I built an image off of that and am preparing to test it. This looks like it might work out just fine. Had to abuse one of our kubernetes nodes - which runs on NixOS also - as a makeshift build-server, but... I have an image, and that is what matters.

Thanks a bunch for the pointers! =)

> I just described the simpler procedure since the OP seemed to be afraid by more complex operations,

Me, personally, I can deal with it just fine. But my collegues? ...not to throw them under the bus, but they are Windows-Native, start to finish. They see a black window with text and _actually_ are scared of it. So I need to keep things as simple as can be when I teach/onboard them to the slightly different process compared to the rpi3/4 setup we have had so far. Believe me, I wish I could work more securely... ;) But our work-time ("punchcard"...?) app runs on Windows inside Tomcat and uses some weird ASP and NET things that are all and entirely proprietary with the administration happening via RDP. Gotta do what I can...
