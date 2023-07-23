From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Sun, 23 Jul 2023 17:19:41 +0000
Message-ID: <242397.rc1271483221@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1271483221
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,90 @@
> +# shellcheck shell=bash disable=SC2154,SC2086
> +
> +# This readonly zigDefaultBuildFlagsArray below is meant to avoid CPU feature
> +# impurity in Nixpkgs. However, this flagset is "unstable": it is specifically
> +# meant to be controlled by the upstream developer, and she is not obliged to

```suggestion
# meant to be controlled by the upstream developers, and they are not obliged to
```
