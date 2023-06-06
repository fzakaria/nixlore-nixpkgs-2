From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Tue, 06 Jun 2023 22:20:26 +0000
Message-ID: <202454.c1579532481@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1579532481
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, too late, @erictapen was much faster and I somehow didn't spot it until I was wondering why nix kept producing the same hash: https://github.com/NixOS/nixpkgs/commit/aa5acfed2758882ee14ae79ce506d9459552a1b9

Now to check if it actually fixes the issue.
