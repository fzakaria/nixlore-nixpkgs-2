From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Sun, 10 Sep 2023 22:57:18 +0000
Message-ID: <232392.r1618940861@nixpkgs.nixlore.dev>
In-Reply-To: <232392@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#pullrequestreview-1618940861
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work, welcome to nixpkgs!

Please split `cantools` and `textparser` into two separate commits, titled according to [convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions):

* `python3Packages.textparser: init at 0.24.0`
* `python3Packages.cantools: init at 38.0.2`

---

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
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
