From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Fri, 30 Apr 2021 13:14:45 +0000
Message-ID: <121117.rc623867757@nixpkgs.nixlore.dev>
In-Reply-To: <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev> <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#discussion_r623867757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rpiplay/default.nix b/pkgs/servers/rpiplay/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, pkg-config, fetchFromGitHub, fetchpatch, cmake, wrapGAppsHook, avahi, avahi-compat, openssl, gst_all_1, libplist }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rpiplay";
> +  version = "unstable-2021-04-29";

```suggestion
  version = "unstable-2021-02-27";
```

This is supposed to be the commit date, not the date of initially fetching.
