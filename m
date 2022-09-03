From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:46:43 +0000
Message-ID: <189539.rc962090834@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962090834
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  fetchNpmDeps =
> +    { name ? "npm-deps"
> +    , src ? null
> +    , srcs ? [ ]
> +    , patches ? [ ]
> +    , sourceRoot ? [ ]
> +    , hash ? ""

Should support for `sha256` be added, to match other fetchers? (As well as adding `npmDepsSha256` to `buildNpmPackage`.)
