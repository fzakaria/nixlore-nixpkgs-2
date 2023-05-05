From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qucs-s: 0.0.22 -> 1.0.2
Date: Fri, 05 May 2023 18:15:17 +0000
Message-ID: <223378.c1536609445@nixpkgs.nixlore.dev>
In-Reply-To: <223378@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378#issuecomment-1536609445
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it works!

What I did:
1. Install ngspice (edit my configuration.nix, then nixos-rebuild switch)
2. Verify that it is available by typing "ngspice" in the console
3. nix-build -A qucs-s
4. Execute binary: /nix/store/7zj3dla8nqggfgk98viiy0wvlc0sx8pm-qucs-s-1.0.2/bin/qucs-s
5. Copied the example "/nix/store/7zj3dla8nqggfgk98viiy0wvlc0sx8pm-qucs-s-1.0.2/share/qucs-s/examples/ngspice/audio_amp.sch" to my workspace. (It was important to use the official example, as my selfmade simple example failed to run... The tool said something like "ngspice can not be executed", which is probably a misleading error message from qucs-s.)
6. Opened it and ran by "F2"
Also When I look at "Simulation -> Select default simulator" I see that "ngspice" is selected as "default simulator" and "ngspice" is the text in the field about the "ngspice executable location".

Thanks for your work!
