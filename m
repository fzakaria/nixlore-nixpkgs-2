From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 30 Jul 2020 20:59:36 +0000
Message-ID: <92814.rc463268012@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r463268012
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dart-sass/default.nix b/pkgs/development/tools/dart-sass/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  executables = {
> +    dart-sass = "sass";
> +    sass = "sass";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "The reference implementation of Sass, written in Dart.";
> +    homepage = "https://sass-lang.com/dart-sass";

please add license
