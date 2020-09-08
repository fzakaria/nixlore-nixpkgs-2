From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 08 Sep 2020 20:16:38 +0000
Message-ID: <91295.c689112261@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-689112261
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested by overriding an input in my flake and it too didn't pull in haskell. But changing `doTest` to true made it try and build ghc.
