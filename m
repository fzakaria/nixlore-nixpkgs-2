From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Tue, 12 Sep 2023 15:27:19 +0000
Message-ID: <248184.rc1323218486@nixpkgs.nixlore.dev>
In-Reply-To: <248184.rc1323153808@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.rc1323153808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1323218486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -257,7 +257,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
>  # PHP interpreter, packages, extensions, tests and documentation
>  /doc/languages-frameworks/php.section.md          @aanderse @drupol @etu @globin @ma27 @talyz
>  /nixos/tests/php                                  @aanderse @drupol @etu @globin @ma27 @talyz
> -/pkgs/build-support/build-pecl.nix                @aanderse @drupol @etu @globin @ma27 @talyz
> +/pkgs/build-support/php                           @aanderse @drupol @etu @globin @ma27 @talyz

I'm afraid this is going to be quite cumbersome. Creating that directory is essential since it contains new files required for the new builder.
This PR has been opened since April and I **guess** most of the maintainers are OK with this; if this was something sensitive, they would have raised their voice immediately.
