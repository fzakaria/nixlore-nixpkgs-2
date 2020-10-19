From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aide: update metadata
Date: Mon, 19 Oct 2020 19:18:18 +0000
Message-ID: <101086.rc508003460@nixpkgs.nixlore.dev>
In-Reply-To: <101086.patch.82b7ed4fcbc5@nixpkgs.nixlore.dev>
References: <101086@nixpkgs.nixlore.dev> <101086.patch.82b7ed4fcbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101086#discussion_r508003460
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aide/default.nix b/pkgs/tools/security/aide/default.nix
> @@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
>      ];
>  
>    meta = with stdenv.lib; {
> -    homepage = "http://aide.sourceforge.net/";
> +    homepage = "https://aide.github.io/";
>      description = "A file and directory integrity checker";
> -    license = licenses.free;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
https://github.com/aide/aide/blob/f2645b13adbef89648e5aa6689356265047ba7c8/COPYING#L296
