From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 05:00:47 +0000
Message-ID: <123725.c1287619400@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287619400
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your post says `dtparm`, but it should be `dtparam` - did the same typo make it into your config?

D'oh! The typo made its way into the config first, actually. Thank you for catching it. It works as advertised if you actually type it correctly.

I think there are some lessons learned here that can be documented on the wiki, perhaps? I would be happy to try my hand at those changes, though I have never done so before.

As for your issue, did you have any luck finding why Bluetooth (either via `btattach` or `krnbt`) is working for me and not for you?
