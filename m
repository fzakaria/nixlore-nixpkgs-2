From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdfgo: init at git commit 9f0b3325eed3
Date: Mon, 29 Aug 2022 01:13:03 +0000
Message-ID: <188351.rc956814949@nixpkgs.nixlore.dev>
In-Reply-To: <188351.rc956786447@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev> <188351.rc956786447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351#discussion_r956814949
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +
> +buildGo118Module rec {

```
error: builder for '/nix/store/nb98rqizzsglyfizf8ivskd3mnxbv2qh-tdfgo-unstable-2022-08-25.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/6gld9jashi8ggkin3y9nxhq3hf8p3axl-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yap7vsg676jvnx2r4zc265gnqdzmq34q-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v65hf4895x3sxcn7q8rb9pgz996q09iz-nixos-system-hyperion-22.05.2134.e43cf174846.drv' failed to build
```
