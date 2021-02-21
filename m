From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitmproxy: 5.3.0 -> 6.0.2
Date: Sun, 21 Feb 2021 23:10:42 +0000
Message-ID: <113948.rc579881649@nixpkgs.nixlore.dev>
In-Reply-To: <113948.patch.ff770828bab9@nixpkgs.nixlore.dev>
References: <113948@nixpkgs.nixlore.dev> <113948.patch.ff770828bab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113948#discussion_r579881649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -96,21 +87,39 @@ buildPythonPackage rec {
> [...]
>      pytest-asyncio
> +    pytest-timeout
> +    pytest-xdist
> +    pytestCheckHook
>      requests
>    ];
>  
> +  doCheck = (!stdenv.isDarwin);

```suggestion
  doCheck = !stdenv.isDarwin;
```
