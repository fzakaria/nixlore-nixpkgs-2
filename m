From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 05 Jun 2024 18:20:46 +0000
Message-ID: <174113.c2150682576@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2150682576
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build "<nixpkgs>" --argstr system "i686-linux" --no-out-link -A $lib`

You would need to use some 32-bit ARM system there, assuming you're building on a 64-bit ARM device. I.e. `armv7l-linux`.
