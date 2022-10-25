From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at unstable-2022-08-23
Date: Tue, 25 Oct 2022 07:20:56 +0000
Message-ID: <191058.c1290104791@nixpkgs.nixlore.dev>
In-Reply-To: <191058@nixpkgs.nixlore.dev>
References: <191058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191058#issuecomment-1290104791
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #195221, the build time takes a while and the total size of the package is fairly large, so I've updated the PR to use a [multiple-output package](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-), using [`comixcursors`](https://github.com/NixOS/nixpkgs/blob/0e6df35f39651504249a05191f9a78d251707e22/pkgs/data/icons/comixcursors/default.nix) as a reference ([relevant PR](https://github.com/NixOS/nixpkgs/pull/160069)). Like the `comixcursors` package, no output is installed by default and in order to use a variant, the corresponding output attribute needs to be referenced e.g. `pkgs.catppuccin-cursors.frappeBlue`.
