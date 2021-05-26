From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Wed, 26 May 2021 13:04:47 +0000
Message-ID: <123095.c848752083@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-848752083
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Support for other architectures (riscv is prob not supported, not sure bout arm)

The same project also has the ARM bootstrap WIP, see for instance the [seeds](https://github.com/oriansj/mescc-tools-seed).

> For more exotic stuff like osx/windows/bsd we would still rely on the same tarballs?

Indeed, this just for Linux bootstrap, but shouldn't affect the others much, since we separate stdenvs anyway.

> There is a lot of work involved to bootstrap something, reproducibility probably would be a pain

The bootstrappable people put a lot of emphasis on reproducibility for their stages (up to and not including GCC), so I think this would help.

EDIT:  for now, only the x86-linux bootstrap is demonstrably mature enough to be a viable replacement for our current tarball
