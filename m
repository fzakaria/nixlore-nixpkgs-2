From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Tue, 26 Jul 2022 16:57:29 +0000
Message-ID: <182966.c1195739477@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1195739477
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I even tried to test the test-script proposed https://github.com/NixOS/nixpkgs/issues/127443 proposed

Did you check if the evdev name of the keyboard is correct? It may have changed since I've written that test.

In any case, I always recommend to use [xkb](https://nixos.org/manual/nixos/stable/#custom-xkb-layouts) to customise the layout: the syntax is clearer and device independent, also you don't have to rebuild the X server anymore after adding a new layout.
