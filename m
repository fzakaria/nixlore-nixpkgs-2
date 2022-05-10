From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtkd: 3.9.0 -> 3.10.0 and add possibility to use different D compilers
Date: Tue, 10 May 2022 15:13:17 +0000
Message-ID: <143912.rc869363826@nixpkgs.nixlore.dev>
In-Reply-To: <143912.patch.945365017ae5@nixpkgs.nixlore.dev>
References: <143912@nixpkgs.nixlore.dev> <143912.patch.945365017ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143912#discussion_r869363826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -1,39 +1,24 @@
> [...]
> -    # Fix breakage with dmd ldc 1.26 and newer
> -    (fetchpatch {
> -      url = "https://github.com/gtkd-developers/GtkD/commit/323ff96c648882eaca2faee170bd9e90c6e1e9c3.patch";
> -      sha256 = "1rhyi0isl6fl5i6fgsinvgq6v72xq7c6sajrxcsnmrzpvw91il3d";
> -    })
> -  ];
> -
>    prePatch = ''

```suggestion
  postPatch = ''
```
