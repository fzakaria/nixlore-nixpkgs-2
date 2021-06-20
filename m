From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Sun, 20 Jun 2021 15:47:33 +0000
Message-ID: <119564.rc654953902@nixpkgs.nixlore.dev>
In-Reply-To: <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r654953902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14085,6 +14085,8 @@ in
>    swig = swig3;
>    swigWithJava = swig;
>  
> +  c2ffi = callPackage ../development/tools/misc/c2ffi/default.nix { };

```suggestion
  c2ffi = callPackage ../development/tools/misc/c2ffi { };
```
