From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Fri, 24 Dec 2021 12:49:50 +0000
Message-ID: <151919.rc775005673@nixpkgs.nixlore.dev>
In-Reply-To: <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r775005673
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbgx/default.nix b/pkgs/development/libraries/libusbgx/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, bash-completion, pkg-config, libconfig, autoreconfHook }:
> +stdenv.mkDerivation {
> +  pname = "libusbgx";
> +  version = "2021-10-31";

```suggestion
  version = "unstable-2021-10-31";
```
Since tag isn't a release, and several years newer than the latest it makes sense to communicate that it's quote on quote unstable.
