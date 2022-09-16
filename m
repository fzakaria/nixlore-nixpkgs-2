From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Fri, 16 Sep 2022 19:54:11 +0000
Message-ID: <191538.r1111151595@nixpkgs.nixlore.dev>
In-Reply-To: <191538@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#pullrequestreview-1111151595
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good and I'm glad to finally see the removal of the binary blob.

I tested `ubootRock64v2` on my ROCK64 v2 and it boots, although not completely reliably. I don't have physical or UART access to the board right now (just a remote power switch), so I don't have any idea where it is getting stuck (it might not be U-Boot).
