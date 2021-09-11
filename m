From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Sat, 11 Sep 2021 13:32:31 +0000
Message-ID: <136976.rc706613654@nixpkgs.nixlore.dev>
In-Reply-To: <136976.patch.b301d61802f7@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev> <136976.patch.b301d61802f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#discussion_r706613654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -36,6 +36,10 @@ buildPythonApplication rec {
>      pyusb
>    ];
>  
> +  postConfigure = ''
> +    cp ${setuppy} setup.py

This could be replaced with a simple
```
echo "
...
" > setup.py
```
