From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Sat, 04 Feb 2023 00:40:43 +0000
Message-ID: <214011.rc1096411450@nixpkgs.nixlore.dev>
In-Reply-To: <214011.patch.237abc78ec6b@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.patch.237abc78ec6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1096411450
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7139,6 +7139,11 @@ self: super: with self; {
>  
>    pixelmatch = callPackage ../development/python-modules/pixelmatch { };
>  
> +  pjsua2 = toPythonModule (pkgs.pjsip.override {
> +    pythonSupport = true;
> +    inherit python;
> +  });

```suggestion
  }).py;
```
