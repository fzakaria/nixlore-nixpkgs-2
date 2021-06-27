From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wio: 0.0.0+unstable=2021-06-01 -> 0.0.0+unstable=2021-06-27
Date: Sun, 27 Jun 2021 15:49:54 +0000
Message-ID: <128272.rc659340941@nixpkgs.nixlore.dev>
In-Reply-To: <128272.patch.572c9219ad1f@nixpkgs.nixlore.dev>
References: <128272@nixpkgs.nixlore.dev> <128272.patch.572c9219ad1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128272#discussion_r659340941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wio/default.nix b/pkgs/applications/window-managers/wio/default.nix
> @@ -20,23 +20,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wio";
> -  version = "0.0.0+unstable=2021-06-01";
> +  version = "0.0.0+date=2021-06-27";

How often do we want to come up with new version formats?

```suggestion
  version = "unstable-2021-06-27";
```
