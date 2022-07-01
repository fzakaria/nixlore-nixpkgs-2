From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 01 Jul 2022 18:21:34 +0000
Message-ID: <112677.c1172603981@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-1172603981
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that a solution has to be provided for that issue, but *this is not it*.

The `boot.loader.raspberrypi` gives the illusion of working correctly, but is easy to accidentally misuse, and could just as well break systems rather than fix them.

I do not know what the proper solution for handling *platform firmware* (U-Boot) updates is. It should not be tied to the NixOS generations lifecycle, as it cannot fulfill the guarantees from it.
