From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Thu, 16 Feb 2023 20:13:51 +0000
Message-ID: <213867.r1302212218@nixpkgs.nixlore.dev>
In-Reply-To: <213867@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#pullrequestreview-1302212218
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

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
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.

##### Possible improvements

##### Comments
Game runs (created a galaxy). fullscreen (I'm on wayland) was a little smaller than my resolution, didn't test further

Reviewed-by: Zaechus <Zaechus@users.noreply.github.com>
