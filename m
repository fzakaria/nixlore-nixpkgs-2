From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-utils: 3.26 -> 3.26.1
Date: Thu, 05 May 2022 14:04:10 +0000
Message-ID: <171323.rc865944707@nixpkgs.nixlore.dev>
In-Reply-To: <171323.patch.23c4e4aa6d0d@nixpkgs.nixlore.dev>
References: <171323@nixpkgs.nixlore.dev> <171323.patch.23c4e4aa6d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171323#discussion_r865944707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -14,16 +14,21 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-G2Fy9PEYtq0dIWhsgV4HZa5y+wLxcI3CYSgDL6ijkdo=";
> +    hash = "sha256-GK/036zijOSi9IWZSFifXrexY8dyo6cfwWyaF06x82c=";
>    };
>  
> +  preBuild = ''

```suggestion
  postPatch = ''
```
