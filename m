From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Wed, 06 Dec 2023 10:35:17 +0000
Message-ID: <242313.c1842610099@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1842610099
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @MangoIV. I also use a Keyboard with ZMK (Kinesis Adv360) on NixOS (kernel 6.6.3) and can chime in and say that the fix https://github.com/zmkfirmware/zmk/issues/1487#issuecomment-1836675169 worked for me. I can finally use the Adv360 via Bluetooth. (I also had to use bluetuith to actually pair the Keyboard if that  helps as bluetoothctl didn't work)
