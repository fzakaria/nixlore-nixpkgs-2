From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Sun, 23 Jan 2022 12:02:51 +0000
Message-ID: <156110.rc790266867@nixpkgs.nixlore.dev>
In-Reply-To: <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev> <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#discussion_r790266867
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
> @@ -0,0 +1,646 @@
> [...]
> +      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
> +      build --extra_toolchains=@bazel_tools//tools/jdk:nonprebuilt_toolchain_definition
> +      build --verbose_failures
> +      build --curses=no
> +      build --sandbox_debug
> +      EOF
> +
> +

```suggestion

```
trailing spaces
