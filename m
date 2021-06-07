From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Mon, 07 Jun 2021 15:15:10 +0000
Message-ID: <126032.rc646687274@nixpkgs.nixlore.dev>
In-Reply-To: <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r646687274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +mkdir build
> +cd build
> +cmake .. $cmakeFlags
> +```
> +
> +#### Variables controlling CMake
> +
> +##### dontUseCmakeConfigure

Could you please wrap these in backticks like the meson docs do? And optionally add anchors – something like `{#ssec-cmake-vars-dontUseCmakeConfigure}` appended to the heading line.
