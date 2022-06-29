From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipefreespace: new package
Date: Wed, 29 Jun 2022 20:16:21 +0000
Message-ID: <179598.r1023947572@nixpkgs.nixlore.dev>
In-Reply-To: <179598@nixpkgs.nixlore.dev>
References: <179598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179598#pullrequestreview-1023947572
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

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
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`. **N/A**
- [x] patches that are remotely available are fetched with `fetchpatch` **N/A**

##### Possible improvements
- Small nitpicks
- we generally prefer to have exactly two commits: "maintainers: add catap" and then "wipefreespace: init at 2.5" with the appropriate content.

##### Comments
Welcome aboard
