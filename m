From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {libsForQt5.qzxing,qt6Packages.qzxing}: init at 3.3.0
Date: Sat, 02 Dec 2023 11:04:50 +0000
Message-ID: <260886.c1837121151@nixpkgs.nixlore.dev>
In-Reply-To: <260886@nixpkgs.nixlore.dev>
References: <260886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260886#issuecomment-1837121151
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260886` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libsForQt5.qzxing (plasma5Packages.qzxing)
- qt6Packages.qzxing

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
  - `ldd` is able to resolve their deps though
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

LGTM, thanks!
