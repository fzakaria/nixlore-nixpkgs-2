From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soapyrtlsdr: 0.3.0 -> 0.3.3
Date: Mon, 25 Jul 2022 02:51:33 +0000
Message-ID: <182762.r1048755404@nixpkgs.nixlore.dev>
In-Reply-To: <182762@nixpkgs.nixlore.dev>
References: <182762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182762#pullrequestreview-1048755404
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few (minor) things:

1. `soapyrtlsdr: Fix build on Darwin` -> `soapyrtlsdr: fix build on darwin` (or Darwin, it doesn't really matter, what matters is the lowercase `f`)
2. Split the maintainers commit into two, one adding yourself as a maintainer (`maintainers: add luizribeiro`), and one adding yourself as a maintainer to the package (i.e. `soapyrtlsdr: add luizribeiro  as maintainer`)
