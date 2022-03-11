From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:05:15 +0000
Message-ID: <163582.rc824857158@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.2c02eb4aa93d@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.2c02eb4aa93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824857158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -8,18 +8,20 @@ stdenv.mkDerivation rec {
> [...]
>      # unicode file names lead to different checksums on HFS+ vs. other
>      # filesystems because of unicode normalisation
>      postFetch = ''
>        rm $out/src/rct/tests/testfile_*.txt
>      '';
>    };
>  
> +

```suggestion
```
