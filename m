From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Thu, 30 Nov 2023 23:04:22 +0000
Message-ID: <238711.r1758628644@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#pullrequestreview-1758628644
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseeds and closes #271160

Result of `nixpkgs-review pr 238711` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- contour
- contour.terminfo
- libunicode
- termbench-pro

- [x] package path fits guidelines
- [x] package name fits guidelines
- [ ] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
