From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Mon, 10 Apr 2023 15:30:12 +0000
Message-ID: <224090.rc1161821493@nixpkgs.nixlore.dev>
In-Reply-To: <224090.rc1161042878@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.rc1161042878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1161821493
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -55,37 +71,67 @@ let
>        export SNAPSHOT_PATH="$FLUTTER_ROOT/bin/cache/flutter_tools.snapshot"
>        export STAMP_PATH="$FLUTTER_ROOT/bin/cache/flutter_tools.stamp"
>  
> -      export DART_SDK_PATH="${dart}"
> +      export DART_SDK_PATH="$(which dart)"

Not anymore. Will fix the variable name tho.
