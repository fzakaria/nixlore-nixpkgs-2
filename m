From: "stewartbutler" <stewartbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6: Add diffutils and gnupatch to initialEnvironment
Date: Tue, 12 Sep 2023 17:01:21 +0000
Message-ID: <250103.rc1323329352@nixpkgs.nixlore.dev>
In-Reply-To: <250103.patch.a8f616d11c6d@nixpkgs.nixlore.dev>
References: <250103@nixpkgs.nixlore.dev> <250103.patch.a8f616d11c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250103#discussion_r1323329352
X-GitHub-Login: stewartbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -110,10 +110,12 @@ let
> [...]
>        bash
>        coreutils
> +      diffutils
>        file
>        findutils
>        gawk
>        gnugrep
> +      gnupatch

I think you need to add these up in the args of the derivation as well.
