From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Thu, 01 Apr 2021 16:15:06 +0000
Message-ID: <118132.rc605782166@nixpkgs.nixlore.dev>
In-Reply-To: <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev> <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#discussion_r605782166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
> @@ -7,19 +7,19 @@ stdenv.mkDerivation rec {
>      url = "http://downloads.xiph.org/releases/theora/${name}.tar.gz";
>      sha256 = "0swiaj8987n995rc7hw0asvpwhhzpjiws8kr3s6r44bqqib2k5a0";
>    };
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix error in autoconf scripts
    (fetchpatch {
```
