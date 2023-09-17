From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 17:04:25 +0000
Message-ID: <255574.rc1328118404@nixpkgs.nixlore.dev>
In-Reply-To: <255574@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328118404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42338,4 +42338,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  arrpc = callPackage ../by-name/ar/arrpc {};

```suggestion
```
