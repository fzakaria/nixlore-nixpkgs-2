From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 09:54:15 +0000
Message-ID: <111616.c871260439@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-871260439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit @lovesegfault rebased and updated glibc. I'd suggest we all build `pkgs/stdenv/linux/make-bootstrap-tools.nix` from 1e5eace3d9e759c3194cf98876499880f0960605 to verify them. As soon as @lovesegfault has access to tarballs.nixos.org (https://github.com/NixOS/nixos-org-configurations/pull/153), we can upload it there and update the bootstrap-file expressions.

I'd still like to have a review from e.g. @vcunat / @FRidh / @Ericson2314 after that, but then we should be good to go :)
