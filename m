From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Sat, 16 Oct 2021 16:47:06 +0000
Message-ID: <141064.rc730285823@nixpkgs.nixlore.dev>
In-Reply-To: <141064.patch.be65832c3df8@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.patch.be65832c3df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r730285823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, stdenv, fetchFromGitHub, capnproto }:
> +
> +stdenv.mkDerivation {
> +  pname = "ekam";
> +  version = "2021-09-18";
> +  src = fetchFromGitHub {

```suggestion
  version = "unstable-2021-09-18";

  src = fetchFromGitHub {
```
