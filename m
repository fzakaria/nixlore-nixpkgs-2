From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Wed, 03 Feb 2021 10:51:31 +0000
Message-ID: <105439.rc569315223@nixpkgs.nixlore.dev>
In-Reply-To: <105439.rc569313539@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.rc569313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r569315223
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -86,5 +86,6 @@ buildBazelPackage rec {
>      license = licenses.asl20;
>      maintainers = [ maintainers.uri-canva ];
>      platforms = platforms.darwin ++ platforms.linux;
> +    broken = stdenv.isDarwin;

Doh. :facepalm: Fixed.
