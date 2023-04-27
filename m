From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.4.0->5.4.1
Date: Thu, 27 Apr 2023 00:53:11 +0000
Message-ID: <227432.rc1178523086@nixpkgs.nixlore.dev>
In-Reply-To: <227432.rc1177810137@nixpkgs.nixlore.dev>
References: <227432@nixpkgs.nixlore.dev> <227432.rc1177810137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227432#discussion_r1178523086
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -67,7 +67,6 @@ let
>          --output_user_root="$bazelUserRoot" \
>          ${cmd} \
>          --curses=no \
> -        -j $NIX_BUILD_CORES \

Oh never mind, the remote worker is a separate binary.
