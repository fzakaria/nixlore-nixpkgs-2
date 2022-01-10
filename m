From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Mon, 10 Jan 2022 19:51:29 +0000
Message-ID: <154308.c1009287164@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1009287164
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, that is a copy-paste error (I also verified aarch64, but it is not affected) - should have been `nixpkgs#legacyPackages.armv7l-linux.bash` (I've fixed that now).

Building with qemu-binfmt is full emulation of the target architecture and _should_ yield identical results to building on real hardware (i.e. slow but reliable) - I don't think that's the issue.

I can rebuild to get the logs in a few hours.
