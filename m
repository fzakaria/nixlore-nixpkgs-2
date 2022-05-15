From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount-language-server: refactor -> 1.1.1
Date: Sun, 15 May 2022 11:20:29 +0000
Message-ID: <171766.rc873152964@nixpkgs.nixlore.dev>
In-Reply-To: <171766.patch.79772f20c52d@nixpkgs.nixlore.dev>
References: <171766@nixpkgs.nixlore.dev> <171766.patch.79772f20c52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171766#discussion_r873152964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31284,6 +31284,8 @@ with pkgs;
>  
>    beancount = with python3.pkgs; toPythonApplication beancount;
>  
> +  beancount-language-server = callPackage ../development/tools/beancount-language-server/default.nix {};

```suggestion
  beancount-language-server = callPackage ../development/tools/beancount-language-server {};
```
