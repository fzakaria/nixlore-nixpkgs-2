From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: use a minimal xserver build
Date: Fri, 28 Apr 2023 15:22:28 +0000
Message-ID: <228094.c1527729053@nixpkgs.nixlore.dev>
In-Reply-To: <228094@nixpkgs.nixlore.dev>
References: <228094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228094#issuecomment-1527729053
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the aaaaxy test in `nixos/tests/aaaaxy.nix`. The game needs GLX.
What is the alternative? How can I make the test work again?
