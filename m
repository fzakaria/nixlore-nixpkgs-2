From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.linux_4_4: drop
Date: Fri, 11 Feb 2022 17:53:47 +0000
Message-ID: <159237.c1036465112@nixpkgs.nixlore.dev>
In-Reply-To: <159237@nixpkgs.nixlore.dev>
References: <159237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159237#issuecomment-1036465112
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably have an entry for `linuxKernel.kernels.linux_4_4` as well. There's a possibility that people adopted the more structured path.

I agree, but I'm unsure how. Maybe in `pkgs/top-level/linux-kernels.nix`?
I think when we remove non-LTS kernels we don't add `throw`s, so I can't copy&paste that and we haven't removed an LTS since all of this restructuring happened.
