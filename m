From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 17:40:13 +0000
Message-ID: <169148.c1101597468@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101597468
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `cudatoolkit/versions.toml`

Ok, actually tensorflow and jaxlib are still pinned to `cudaPackages_11_2` and override `cudnn` to `cudnn_8_1_1`, so they're all pulling in `gcc9`. Idk about unpinning tensorflow, but I'm pretty sure we should be safe to switch jaxlib to the default cuda packages
