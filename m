From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 22:38:26 +0000
Message-ID: <229770.rc1185576402@nixpkgs.nixlore.dev>
In-Reply-To: <229770.patch.211d7f629255@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.patch.211d7f629255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1185576402
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sass";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-U6enz8yJcc4Wf8m54eYIAnVg/jsGi247Wy8lp1r1wg4=";
> +  };
> +
> +  pubspecLockFile = ./pubspec.lock;

Was going to mention it was weird that dart-sass didn't include a `pubspec.lock`, but it looks like @lelgenio already opened [a PR](https://github.com/sass/dart-sass/pull/1948) for that! So hopefully it'll be in the next release.
