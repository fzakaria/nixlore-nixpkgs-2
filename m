From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Tue, 24 Oct 2023 22:40:01 +0000
Message-ID: <258558.r1695995275@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#pullrequestreview-1695995275
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## package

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

## module

- [x] module path fits the guidelines
- [x] module tests succeed on x86_64-linux
- [x] options have appropriate types
- [ ] options have default
    - passphraseFile is missing, but shouldn't IMO have one
- [x] options have example
    - ~~passphraseFile is missing~~
    - (and some trivial ones which don't really need one, since the default is sufficient)
- [x] options have descriptions
- [x] No unneeded package is added to environment.systemPackages
- [x] meta.maintainers is set
- [x] module documentation is declared in meta.doc

---

Very close now, we'll likely merge it before the feature freeze. I'm not confident yet merging nixos modules however, so i'll post it on matrix once these nits are fixed.
