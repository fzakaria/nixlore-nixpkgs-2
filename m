From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Refactor alsa-project programs
Date: Sat, 12 Jun 2021 17:12:08 +0000
Message-ID: <126440.c860081883@nixpkgs.nixlore.dev>
In-Reply-To: <126440@nixpkgs.nixlore.dev>
References: <126440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126440#issuecomment-860081883
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR modified hackage-packages.nix which is an auto-generated file. I only realized by accident that this breaks a number haskellPackages. We will need to change the alias in cabal2nix.

Edit: I had actually seen this PR before but because github was overwhelmed with the number of touched files I missed that it touches hackage-packages.nix.
