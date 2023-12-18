From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-download-manager: init at 0.1.2
Date: Mon, 18 Dec 2023 19:57:03 +0000
Message-ID: <245900.r1787580501@nixpkgs.nixlore.dev>
In-Reply-To: <245900@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900#pullrequestreview-1787580501
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 245900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
  - `env -i ldd` is happy, daemons run and the strace looks sane, didn't test with any client application
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
  - unsure about cmake-extras
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

Sorry to hit you with comment nits.
Note to self: CI is all green

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
