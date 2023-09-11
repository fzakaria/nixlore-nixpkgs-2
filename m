From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Mon, 11 Sep 2023 23:18:18 +0000
Message-ID: <232392.r1620969648@nixpkgs.nixlore.dev>
In-Reply-To: <232392@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#pullrequestreview-1620969648
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a minor nit left.
BTW, if you change the pull title to `python3Packages.cantools: init at xyz` then a nixpkgs comitter is more likely to stroll by ;)

---

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

Result of `nixpkgs-review pr 232392` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- python310Packages.cantools
- python310Packages.cantools.dist
- python310Packages.textparser
- python310Packages.textparser.dist
- python311Packages.cantools
- python311Packages.cantools.dist
- python311Packages.textparser
- python311Packages.textparser.dist

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
