From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: fix on darwin
Date: Sun, 22 May 2022 19:56:39 +0000
Message-ID: <174026.r981011625@nixpkgs.nixlore.dev>
In-Reply-To: <174026@nixpkgs.nixlore.dev>
References: <174026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174026#pullrequestreview-981011625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, macos 10.15, nixos x86_64

FWIW my guess is the test failure on darwin is down to the same host trying build the python 3.9 & 3.10 variants at the same time and colliding on port 8000, darwin not having network namespaces - I propose a slightly drastic solution for that in #147054

Reviewed-by: risicle <risicle@users.noreply.github.com>
