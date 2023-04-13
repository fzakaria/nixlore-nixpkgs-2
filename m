From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_supercollider:_3.12.2_=E2=86=92_3.13.0?=
Date: Thu, 13 Apr 2023 00:41:11 +0000
Message-ID: <217531.rc1164806823@nixpkgs.nixlore.dev>
In-Reply-To: <217531.patch.69200947a9bd@nixpkgs.nixlore.dev>
References: <217531@nixpkgs.nixlore.dev> <217531.patch.69200947a9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217531#discussion_r1164806823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -8,22 +8,16 @@
> [...]
>    };
>  
>    patches = [
>      # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
>      ./supercollider-3.12.0-env-dirs.patch
> -
> -    # fix issue with libsndfile >=1.1.0
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
