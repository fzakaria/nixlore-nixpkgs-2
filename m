From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: discourage setting `phases`, document/encourage runHook instead.
Date: Sat, 12 Feb 2022 06:33:39 +0000
Message-ID: <159337.rc805126218@nixpkgs.nixlore.dev>
In-Reply-To: <159337.patch.02a8d5984cf5@nixpkgs.nixlore.dev>
References: <159337@nixpkgs.nixlore.dev> <159337.patch.02a8d5984cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159337#discussion_r805126218
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -103,7 +103,8 @@ Sample template for a new package review is provided below.
>  - [ ] `meta.maintainers` is set
>  - [ ] build time only dependencies are declared in `nativeBuildInputs`
>  - [ ] source is fetched using the appropriate function
> -- [ ] phases are respected
> +- [ ] the list of `phases` is not overridden
> +- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.

Nice!
