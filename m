From: "esselius" <esselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Mon, 08 Aug 2022 17:39:34 +0000
Message-ID: <108984.c1208416097@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1208416097
X-GitHub-Login: esselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @YorikSar I have to disable the Nix sandbox, otherwise I get errors trying to build `python3.10-requests-2.28.0.drv` on darwin. Something about sockets in the test suite. Other than that, it appears to work!

Works with sandbox turned off for me too!

I'm using a docker container as a aarch64-linux builder
