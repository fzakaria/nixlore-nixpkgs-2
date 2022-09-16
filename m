From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Fri, 16 Sep 2022 21:11:18 +0000
Message-ID: <191538.c1249820896@nixpkgs.nixlore.dev>
In-Reply-To: <191538@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#issuecomment-1249820896
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested `ubootRock64v2` on my ROCK64 v2 and it boots, although not completely reliably. I don't have physical or UART access to the board right now (just a remote power switch), so I don't have any idea where it is getting stuck (it might not be U-Boot).

I've actually never had it fail at the u-boot stage already (with the full 1600MT/s), always after a few minutes to hours of operation. The special v2 version has been running on my V2s for ~3 months without any incident. Would be interesting to know if yours actually fails to start u-boot.
