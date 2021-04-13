From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: 6.6.7 -> 6.9.3
Date: Tue, 13 Apr 2021 22:11:41 +0000
Message-ID: <119375.rc612808965@nixpkgs.nixlore.dev>
In-Reply-To: <119375.patch.fc84b559b45f@nixpkgs.nixlore.dev>
References: <119375@nixpkgs.nixlore.dev> <119375.patch.fc84b559b45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119375#discussion_r612808965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, gradle, perl, jre, makeWrapper, makeDesktopItem, mplayer }:
>  
>  let
> -  version = "6.6.7-build-529";
> +  version = "6.9.3-build-305";
>    name = "frostwire-desktop-${version}";

```suggestion
  pname = "frostwire-desktop";
  version = "6.9.3-build-305";
```
