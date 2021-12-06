From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Mon, 06 Dec 2021 14:20:23 +0000
Message-ID: <148906.c986820182@nixpkgs.nixlore.dev>
In-Reply-To: <148906@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#issuecomment-986820182
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to run nix-build nixos/tests/installer.nix, but my machine doesn't seem to be capable enough (seemingly running out of RAM with 16 GB installed + 8 GB swap), exiting after a few minutes with code 137 and the message "Killed". Not showing the log here, because it exited at completely different points on two runs.

That runs all the tests in that file.

Individual tests are available under `nixosTests.installer`
For example
`nix-build -A nixosTests.installer.simple`
