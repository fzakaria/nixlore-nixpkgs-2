From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bazel_git and protobuf-java packages
Date: Wed, 21 Oct 2020 22:32:41 +0000
Message-ID: <101292.rc509761673@nixpkgs.nixlore.dev>
In-Reply-To: <101292.patch.68416f9df3f3@nixpkgs.nixlore.dev>
References: <101292@nixpkgs.nixlore.dev> <101292.patch.68416f9df3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101292#discussion_r509761673
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix
> @@ -0,0 +1,624 @@
> [...]
> +      // (lib.optionalAttrs stdenv.isLinux {
> +          # TODO(timokau) dm-sonnet is broken currently
> +          # dm-sonnet-linux = python3.pkgs.dm-sonnet;
> +      }));
> +    };
> +
> +  src_for_updater = stdenv.mkDerivation rec {
> +    name = "updater-sources";

```suggestion
    name = "updater-sources";
```
