From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Wed, 04 Jan 2023 10:06:11 +0000
Message-ID: <206934.rc1061320275@nixpkgs.nixlore.dev>
In-Reply-To: <206934.patch.bc66db939a67@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev> <206934.patch.bc66db939a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#discussion_r1061320275
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -69,6 +69,9 @@ let
>        srcs.com_google_absl
>        srcs.com_googlesource_code_re2
>        srcs.com_github_cares_cares
> +      srcs."4694024279bdac52b77e22dc87808bd0fd732b69.tar.gz"
> +      srcs."2f9af297c84c55c8b871ba4495e01ade42476c92.tar.gz"
> +      srcs."bazel-gazelle-v0.24.0.tar.gz"

```suggestion
      srcs.com_envoyproxy_protoc_gen_validate
      srcs.com_google_googleapis
      srcs.bazel_gazelle
```
