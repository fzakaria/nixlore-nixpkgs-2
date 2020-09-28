From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Mon, 28 Sep 2020 03:23:41 +0000
Message-ID: <98983.rc495670644@nixpkgs.nixlore.dev>
In-Reply-To: <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r495670644
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -3,21 +3,24 @@
> [...]
>      repo = "bazel-remote";
>      rev = "v${version}";
> -    sha256 = "1fpdw139d5q1377qnqbgkahmdr4mdaa17d2m10wkyvyvijwm4r2m";
> +    sha256 = "1ycffgm5p4xx7dnx2k1bfalwn0s1468849601s4x7fbwmnyp8sjz";
>    };
>  
> -  nativeBuildInputs = [ go git ];
> +  nativeBuildInputs = [ go git python ];

Introduced by https://github.com/buchgr/bazel-remote/commit/cf8988363af5751c0b6194327fe1301d7383eb6f.
