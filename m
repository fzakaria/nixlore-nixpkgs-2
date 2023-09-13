From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Wed, 13 Sep 2023 16:01:21 +0000
Message-ID: <178541.c1717913443@nixpkgs.nixlore.dev>
In-Reply-To: <178541@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#issuecomment-1717913443
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

---

Result of `nixpkgs-review pr 178541` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.aws-encryption-sdk
- python310Packages.aws-encryption-sdk.dist
- python311Packages.aws-encryption-sdk
- python311Packages.aws-encryption-sdk.dist
