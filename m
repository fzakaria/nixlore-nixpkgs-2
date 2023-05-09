From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.maxcube-api: disable
Date: Tue, 09 May 2023 09:56:12 +0000
Message-ID: <230791.rc1188411371@nixpkgs.nixlore.dev>
In-Reply-To: <230791.patch.3831ba1c0914@nixpkgs.nixlore.dev>
References: <230791@nixpkgs.nixlore.dev> <230791.patch.3831ba1c0914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230791#discussion_r1188411371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
> @@ -30,6 +31,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with lib; {
> +    broken = pythonAtLeast "3.11";

```suggestion
    # tests are broken on 3.11 in various ways
    broken = pythonAtLeast "3.11";
```
