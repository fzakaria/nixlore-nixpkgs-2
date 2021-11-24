From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Wed, 24 Nov 2021 23:01:02 +0000
Message-ID: <145610.rc756470093@nixpkgs.nixlore.dev>
In-Reply-To: <145610.r815431247@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.r815431247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r756470093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp3/default.nix b/pkgs/development/libraries/nghttp3/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub
> +, autoreconfHook, pkg-config
> +, cunit, file
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nghttp3";
> +  version = "unstable-2021.11.10";

```suggestion
  version = "unstable-2021-11-10";
```
