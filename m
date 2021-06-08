From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Tue, 08 Jun 2021 03:37:55 +0000
Message-ID: <126032.rc647086095@nixpkgs.nixlore.dev>
In-Reply-To: <126032.rc647075395@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.rc647075395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r647086095
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +##### cmakeFlagsArray
> +
> +Flag array passed to cmake. `cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];`
> +
> +::: note
> +::: title
> +Caution with whitespace
> +:::

I [considered](https://github.com/jgm/pandoc/pull/6922/#issuecomment-738645943) also allowing setting the title using heading but that is not specified anywhere and I had trouble at the time. I could probably whip up an AST transformation if this is something we want to allow.
