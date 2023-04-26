From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Wed, 26 Apr 2023 21:51:45 +0000
Message-ID: <179752.c1524088899@nixpkgs.nixlore.dev>
In-Reply-To: <179752@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#issuecomment-1524088899
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I (gave up) and disabled the vector BLF build. Labplot builds now.

I also directly wrap the `cantor-execsage` script instead of wrapping cantor. I did this since labplot was also failing to load sagemath.
