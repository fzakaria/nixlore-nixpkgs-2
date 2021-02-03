From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Wed, 03 Feb 2021 10:48:54 +0000
Message-ID: <105439.rc569313539@nixpkgs.nixlore.dev>
In-Reply-To: <105439.patch.a42d59b20854@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.patch.a42d59b20854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r569313539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -86,5 +86,6 @@ buildBazelPackage rec {
>      license = licenses.asl20;
>      maintainers = [ maintainers.uri-canva ];
>      platforms = platforms.darwin ++ platforms.linux;
> +    broken = stdenv.isDarwin;

You need to add stdenv to inputs.
