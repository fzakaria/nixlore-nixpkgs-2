From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Tue, 08 Dec 2020 02:15:03 +0000
Message-ID: <102466.rc537980048@nixpkgs.nixlore.dev>
In-Reply-To: <102466.patch.d165922f9e25@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev> <102466.patch.d165922f9e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#discussion_r537980048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httpie/default.nix b/pkgs/tools/networking/httpie/default.nix
> @@ -33,6 +24,8 @@ python3Packages.buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> +  doCheck = !stdenv.isDarwin

```suggestion
  doCheck = !stdenv.isDarwin;
```
