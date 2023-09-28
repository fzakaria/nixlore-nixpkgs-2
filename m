From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Thu, 28 Sep 2023 01:10:08 +0000
Message-ID: <257714.c1738303291@nixpkgs.nixlore.dev>
In-Reply-To: <257714@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#issuecomment-1738303291
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 257714` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- python310Packages.mirakuru
- python310Packages.mirakuru.dist
- python310Packages.port-for
- python310Packages.port-for.dist
- python310Packages.pytest-postgresql
- python310Packages.pytest-postgresql.dist
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python311Packages.port-for
- python311Packages.port-for.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist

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
