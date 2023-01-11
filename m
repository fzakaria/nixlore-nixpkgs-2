From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: postpone checks after install
Date: Wed, 11 Jan 2023 22:29:32 +0000
Message-ID: <210096.c1379567560@nixpkgs.nixlore.dev>
In-Reply-To: <210096@nixpkgs.nixlore.dev>
References: <210096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210096#issuecomment-1379567560
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure is only reproducible on my machine if the sandbox is disabled. Let's see if moving the tests to passthru.tests works.

or `doInstallCheck = !(stdenv.isDarwin && stdenv.isAarch64);` but passthru tests are completely isolated from the build process so they're better
