From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootPinebookPro: init at 2020.07
Date: Mon, 31 Aug 2020 20:24:57 +0000
Message-ID: <96851.c684018303@nixpkgs.nixlore.dev>
In-Reply-To: <96851@nixpkgs.nixlore.dev>
References: <96851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96851#issuecomment-684018303
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most patches are already being upstreamed, really the bunch that isn't is the bunch that configures the custom boot menu :).

I'm not sure about the LED patch, but IIRC *in its current state* it can't be. Though I think, or maybe I imagined, that there is work for "default triggers" with LEDs, just like the kernel supports, which would be the actual mechanism used by U-Boot to configure the LED.

As for the kernel, try 5.9-rc*, it should have better support for the basics (still haven't got around to testing it). Though HDMI output IIRC still requires patches to work.
