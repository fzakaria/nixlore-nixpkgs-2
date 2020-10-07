From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Bump and add dart cache to flutter
Date: Wed, 07 Oct 2020 12:40:08 +0000
Message-ID: <99920.rc500978234@nixpkgs.nixlore.dev>
In-Reply-To: <99920.rc500796773@nixpkgs.nixlore.dev>
References: <99920@nixpkgs.nixlore.dev> <99920.rc500796773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99920#discussion_r500978234
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -10,25 +12,28 @@ in {
> [...]
> -    channel = "beta";
> -    version = "1.20.0-7.2.pre";
> -    filename = "flutter_linux_${version}-${channel}.tar.xz";
> -    sha256Hash = "0w89ig5vi4spa95mf08r4vvwni7bzzdlyhvr9sy1a35qmf7j9s6f";
> -    patches = getPatches ./patches/beta;
> +    pname = "flutter";
> +    channel = "stable";
> +    version = "1.22.0";

Sorry, For some reason when I run `flutter --version` from beta channel it returns exactly the same for `stable`. But checking the git version of flutter repo, I think you are right, done!
