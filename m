From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 11:34:47 +0000
Message-ID: <142301.rc733585120@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.fd2713266992@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.fd2713266992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733585120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
> @@ -15,7 +15,8 @@ buildPythonPackage rec {
>  
>    buildInputs = [ openssl ];
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ cffi six ];
> +  propagatedBuildInputs = [ six cffi ];

```suggestion
  propagatedBuildInputs = [ cffi six ];
```
