From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 01 Sep 2022 06:05:15 +0000
Message-ID: <188086.c1233783342@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1233783342
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've been managing extensions for ungoogled using home-manager for more than a year without the need to patch the browser. Works perfectly, although I agree I had to learn about crx3 to get it working :)

The main advantage of your patch is that you can install extensions globally and without home-manager. I guess chromium upstream will reject the patch, but maybe the ungoogled project could be convinced? Although I could understand if they don't want to maintain yet another patch.
