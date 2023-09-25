From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 520 -> 544, init python3Packages.pillow-heif
Date: Mon, 25 Sep 2023 22:53:40 +0000
Message-ID: <243364.c1734571828@nixpkgs.nixlore.dev>
In-Reply-To: <243364@nixpkgs.nixlore.dev>
References: <243364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243364#issuecomment-1734571828
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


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

---

Result of `nixpkgs-review pr 243364` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- hydrus
- hydrus.doc
- python310Packages.pillow-heif
- python310Packages.pillow-heif.dist
- python311Packages.pillow-heif
- python311Packages.pillow-heif.dist
