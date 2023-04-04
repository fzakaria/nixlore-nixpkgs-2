From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix build reproducibility
Date: Tue, 04 Apr 2023 14:20:24 +0000
Message-ID: <223776.c1496060506@nixpkgs.nixlore.dev>
In-Reply-To: <223776@nixpkgs.nixlore.dev>
References: <223776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223776#issuecomment-1496060506
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --arg pkgs "import ./. {}" ./lib/tests/release.nix` is fine locally, ofborg was probably just having a bad day.
