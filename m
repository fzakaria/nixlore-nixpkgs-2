From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Thu, 21 Sep 2023 23:00:14 +0000
Message-ID: <213907.r1638794288@nixpkgs.nixlore.dev>
In-Reply-To: <213907@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#pullrequestreview-1638794288
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good work, the only blocker is that the commit message does not conform to the nixpkgs format, see inline comments.

---

Result of `nixpkgs-review pr 213907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.onnx-graphsurgeon
- python310Packages.onnx-graphsurgeon.dist
- python311Packages.onnx-graphsurgeon
- python311Packages.onnx-graphsurgeon.dist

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

Imports fine in a pure shell without stdenv, did not test on a ONNX file.
