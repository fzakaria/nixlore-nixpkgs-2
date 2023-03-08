From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Wed, 08 Mar 2023 02:45:28 +0000
Message-ID: <218450.r1329896019@nixpkgs.nixlore.dev>
In-Reply-To: <218450@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#pullrequestreview-1329896019
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [ ] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

* PR title/commit message should be: `rtx: init at <version>`
* Use `rtx` instead of `rtx-cli` for the directory name?
* Enable tests, at least the ones able to run during Nix build
* Add `meta.platforms`
* Nice to have: `meta.changelog = "https://github.com/jdxcode/rtx/releases/tag/v${version}";`

##### Comments

Thank you for working on this, looking good so far, I tested with `nix run nixpkgs#nixpkgs-review -- pr 218450`
