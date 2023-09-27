From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-splitter: init at 1.4
Date: Wed, 27 Sep 2023 23:01:25 +0000
Message-ID: <257438.c1738216729@nixpkgs.nixlore.dev>
In-Reply-To: <257438@nixpkgs.nixlore.dev>
References: <257438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257438#issuecomment-1738216729
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Result of `nixpkgs-review pr 257438` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.sentence-splitter
- python310Packages.sentence-splitter.dist
- python311Packages.sentence-splitter
- python311Packages.sentence-splitter.dist

---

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
