From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyg4ometry: init at 1.0.2
Date: Wed, 09 Aug 2023 20:07:44 +0000
Message-ID: <188437.r1570432204@nixpkgs.nixlore.dev>
In-Reply-To: <188437@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437#pullrequestreview-1570432204
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package build on x86_64-linux
- [ ] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches that are remotely available are fetched with `fetchpatch`

---

Result of `nixpkgs-review pr 188437` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.pyg4ometry
- python310Packages.pyg4ometry.dist
- python311Packages.pyg4ometry
- python311Packages.pyg4ometry.dist

build logs: https://gist.github.com/pbsds/fb0f1f2790250184057d17b2a4627de8
