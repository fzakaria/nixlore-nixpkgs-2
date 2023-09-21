From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Thu, 21 Sep 2023 23:15:25 +0000
Message-ID: <252218.r1638837339@nixpkgs.nixlore.dev>
In-Reply-To: <252218@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#pullrequestreview-1638837339
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm unable to build on master with nixpkgs-review due to [osl being broken](https://hydra.nixos.org/build/235847556), but with `-c commit` it builds fine.
All binaries run fine with `--help`, and the python modules import fine in a pure shell.
I'm for the most part happy, but i have a nit about `$out/plugins` not being at `$out/share/openusd/plugins`

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
