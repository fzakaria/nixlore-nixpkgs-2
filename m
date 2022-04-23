From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails during setuptoolsBuildPhase, but nix-shell executes it fine
Date: Sat, 23 Apr 2022 22:57:29 +0000
Message-ID: <139648.c1107661988@nixpkgs.nixlore.dev>
In-Reply-To: <139648@nixpkgs.nixlore.dev>
References: <139648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139648#issuecomment-1107661988
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like you may need to set TORCH_CUDA_ARCH_LIST as well: 

That's right, e.g. https://github.com/NixOS/nixpkgs/blob/95af2245a32f8e1310ad4e3bf50b76d86ddbbc0a/pkgs/development/python-modules/torchvision/default.nix#L48
