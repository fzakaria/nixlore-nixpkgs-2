From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-utils: 3.26 -> 3.26.1
Date: Thu, 05 May 2022 14:30:05 +0000
Message-ID: <171323.rc865972952@nixpkgs.nixlore.dev>
In-Reply-To: <171323.rc865944707@nixpkgs.nixlore.dev>
References: <171323@nixpkgs.nixlore.dev> <171323.rc865944707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171323#discussion_r865972952
X-GitHub-Login: techknowlogick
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

updated, thanks :)
