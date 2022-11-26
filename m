From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.bluetooth.hsphfpd.enable results in failing telephony_client
Date: Sat, 26 Nov 2022 00:07:47 +0000
Message-ID: <114222.c1327936346@nixpkgs.nixlore.dev>
In-Reply-To: <114222@nixpkgs.nixlore.dev>
References: <114222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114222#issuecomment-1327936346
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some time looking into and it seems that the demo-implementation has some parts which would integrate with telephony but I don't think should be installed per default if hsphfpd is enabled.

I also discovered that it seems to not provide any additional benefit to my setup pipewire, wireplumber, bluez and button-control / gestures of my Pixel Buds Pro only work because of `mpris-proxy` which I've enabled in my home-manager config. So I will just disable hsphfpd.enable.
