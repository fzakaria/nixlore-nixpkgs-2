From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 770 line incomprehensible error message
Date: Sat, 25 Feb 2023 19:36:02 +0000
Message-ID: <239351.c1604177697@nixpkgs.nixlore.dev>
In-Reply-To: <239351@nixpkgs.nixlore.dev>
References: <239351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239351#issuecomment-1604177697
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix eval -f '<nixpkgs>' pkgsMusl.hello --argstr system i686-linux --show-trace

And to state the obvious: `i686` as a primary build target is not even tested on hydra. It's absolutely expected that some things will not work. Normally that small subset of packages required for `i686` is built via `pkgsi686Linux.` build, like `pkgsi686Linux.tbb`.
