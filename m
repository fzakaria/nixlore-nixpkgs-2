From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Tue, 12 Sep 2023 15:14:13 +0000
Message-ID: <248184.rc1323199001@nixpkgs.nixlore.dev>
In-Reply-To: <248184.rc1323153808@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.rc1323153808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1323199001
X-GitHub-Login: RaitoBezarius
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

Please keep the old line or migrate the old line to the new build-pecl.nix, create a new one and add yourself to this one alone or with the consent of the remaining maintainers.

So we move on regarding this.
