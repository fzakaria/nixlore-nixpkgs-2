From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Wed, 04 Jan 2023 10:08:31 +0000
Message-ID: <206934.rc1061322293@nixpkgs.nixlore.dev>
In-Reply-To: <206934.patch.bc66db939a67@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev> <206934.patch.bc66db939a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#discussion_r1061322293
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -54,7 +54,7 @@ let
>        srcs.remote_java_tools_for_testing
>        srcs."coverage_output_generator-v2.6.zip"
>        srcs.build_bazel_rules_nodejs
> -      srcs."android_tools_pkg-0.26.0.tar.gz"
> +      srcs."android_tools_pkg-0.27.0.tar.gz"
>        srcs."zulu11.56.19-ca-jdk11.0.15-linux_x64.tar.gz"

There is not hard rule here, but using a source name instead of the actual archive name may make this list a bit more robust when source versions change in the future.

```suggestion
      srcs.android_tools_for_testing
      srcs.openjdk_linux_vanilla
```
