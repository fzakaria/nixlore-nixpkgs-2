From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Wed, 31 Aug 2022 14:51:27 +0000
Message-ID: <186106.rc959686711@nixpkgs.nixlore.dev>
In-Reply-To: <186106.patch.b4f4f493318f@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev> <186106.patch.b4f4f493318f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#discussion_r959686711
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -52,9 +52,10 @@ let
>        srcs.io_bazel_rules_sass
>        srcs.platforms
>        srcs.remote_java_tools_for_testing
> -      srcs.remote_java_tools_linux
> +      #srcs.remote_java_tools_linux
> +      #srcs."java_tools_linux-v11.8.zip"
> +      #srcs."java_tools-v11.8.zip"

Are these no longer needed? If so, better remove altogether.
