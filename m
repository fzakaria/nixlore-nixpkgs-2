From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Sun, 12 Feb 2023 11:51:09 +0000
Message-ID: <215260.c1427012478@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1427012478
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix develop -j <N>` should increase job parallelism. `nix develop --cores <N>` should increase build parallelism within a job. If you want to build less you can sync to latest commit hydra already built for `staging-next`. For https://hydra.nixos.org/jobset/nixpkgs/staging-next looks like 123c88b is reasonably complete.
