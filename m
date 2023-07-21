From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.imgaug: remove
Date: Fri, 21 Jul 2023 13:57:31 +0000
Message-ID: <242752.c1645634597@nixpkgs.nixlore.dev>
In-Reply-To: <242752@nixpkgs.nixlore.dev>
References: <242752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242752#issuecomment-1645634597
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imgaug is too old, and we should stop using it.
It will never be updated again, as https://github.com/aleju/imgaug/issues/824 shows.

We can ask upstream to stop using imgaug, or we can drop the library and package it with buildPythonApplication since PaddleOCR is also a CLI application.
