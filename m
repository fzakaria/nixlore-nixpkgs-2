From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.2 -> 4.3
Date: Sun, 12 Sep 2021 14:29:54 +0000
Message-ID: <137532.rc706846531@nixpkgs.nixlore.dev>
In-Reply-To: <137532.patch.8471448cf43e@nixpkgs.nixlore.dev>
References: <137532@nixpkgs.nixlore.dev> <137532.patch.8471448cf43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137532#discussion_r706846531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -4,21 +4,22 @@
> [...]
>      rev = version;
> -    sha256 = "1bsinf2r07g8c03mcw4gprl92wmysyaa81s8wyck0c6wdq3hcsnp";
> +    sha256 = "04gmiqg6mq96fw4v1v6947i216fsf0vcnjp3ya8bbii5na91y1aa";
>    };
>  
>    pythonPaths = [ cryptography pyyaml requests ];
> -  buildInputs = [ python perl mock python-dateutil setuptools ] ++ pythonPaths;
> +  buildInputs = [ python perl mock requests-mock python-dateutil setuptools ] ++ pythonPaths;

You are sure this is not a checkInput?
