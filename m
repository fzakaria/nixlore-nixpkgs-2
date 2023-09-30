From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readmdict: init at 0.1.1
Date: Sat, 30 Sep 2023 17:18:20 +0000
Message-ID: <257437.c1741817746@nixpkgs.nixlore.dev>
In-Reply-To: <257437@nixpkgs.nixlore.dev>
References: <257437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257437#issuecomment-1741817746
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parentheses in the `meta.description` is questionable, but i'd say it LGTM.

@ofborg build python310Packages.readmdict python311Packages.readmdict  readmdict

---

Result of `nixpkgs-review pr 257437` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- readmdict (python310Packages.readmdict)
- readmdict.dist (python310Packages.readmdict.dist)
- python311Packages.readmdict
- python311Packages.readmdict.dist

---

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [?] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
