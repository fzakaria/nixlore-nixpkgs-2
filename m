From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasmer: fix Darwin build
Date: Sat, 12 Jun 2021 21:15:31 +0000
Message-ID: <126665.c860109681@nixpkgs.nixlore.dev>
In-Reply-To: <126665@nixpkgs.nixlore.dev>
References: <126665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126665#issuecomment-860109681
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm `python38Packages.wasmer` and `python39Packages.wasmer` now build, macos 10.15. But performing a full `nixpkgs-rebuild` requires building `sanic` right now, which pretty much just hangs my darwin machine. Not your fault.
