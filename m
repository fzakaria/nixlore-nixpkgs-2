From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Wed, 03 Feb 2021 16:31:10 +0000
Message-ID: <93122.c772641090@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-772641090
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo Here.

https://github.com/ShamrockLee/nix-singularity

The container is built with `default.nix`, and a modified version of singularity-tool is in `srcs/singularity-tool.nix`.

The remaining part is the still the same as those in nix-docker, where they were forked.
