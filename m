From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persistent-cache-cpp: init at 1.0.5
Date: Mon, 18 Dec 2023 13:05:55 +0000
Message-ID: <259393.r1786858155@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393#pullrequestreview-1786858155
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259393` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- persistent-cache-cpp
- persistent-cache-cpp.dev
- persistent-cache-cpp.doc

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
  - just a lib, but `env -i ldd` is happy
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

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
