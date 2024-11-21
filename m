From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Thu, 21 Nov 2024 15:30:40 +0000
Message-ID: <188719.c2491547544@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-2491547544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wrapping edgetpu support for USB devices into `hardware.coral` in #357717. It will also migrate the dongle to the dedicated `coral` group (previously plugdev, a debianism that we should not follow).

Would be cool if someone gave it a try. Basically configuring any detector with `type: edgecpu` should result in edgetpu support being provided.
