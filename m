From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Mon, 18 Jan 2021 03:58:08 +0000
Message-ID: <109423.c761964058@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-761964058
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a USB-to-TTL serial cable and used it to capture the boot messages via UART. Here's the full boot log for the image resulting from:

     $ nix-build -A ubootNanoPCT4

https://gist.github.com/tmountain/f3fd939dece80aaeb069c28db7d54e3d

And... here's what a successful boot looks like in case that is helpful (using the pre-built u-boot images from Armbian).

https://gist.github.com/tmountain/6b35dc5890ee15eae3c7ad15752f11c5
