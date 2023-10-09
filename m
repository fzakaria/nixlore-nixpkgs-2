From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-aarch64-embedded: init at 11.3.rel1
Date: Mon, 09 Oct 2023 18:40:40 +0000
Message-ID: <201278.c1753478320@nixpkgs.nixlore.dev>
In-Reply-To: <201278@nixpkgs.nixlore.dev>
References: <201278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201278#issuecomment-1753478320
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm interesting... Have you tried using `pkgsCross.aarch64-embedded.stdenv.cc`? Nix has great support for cross compilation.. See https://nix.dev/tutorials/cross-compilation .
