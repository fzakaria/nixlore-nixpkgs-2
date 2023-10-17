From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Tue, 17 Oct 2023 09:45:09 +0000
Message-ID: <241534.c1766058744@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1766058744
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's neat @SFrijters! Regarding act and power LED configuration you can try my module from https://github.com/pi-bouncer/pi-bouncer/blob/3fcf4b5b2f1bc28821a31ba8ada4a34f0c9d08bb/modules/rpi.nix (don't know how to do eth leds tho).

Thank you @samueldr for deprecating this, it will cause a lot of pain for users using it but it is the right thing to do long-term.
