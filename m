From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: init at 1.11
Date: Wed, 19 May 2021 21:27:12 +0000
Message-ID: <123613.rc635596054@nixpkgs.nixlore.dev>
In-Reply-To: <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
References: <123613@nixpkgs.nixlore.dev> <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123613#discussion_r635596054
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27039,6 +27039,8 @@ in
>  
>    write_stylus = libsForQt5.callPackage ../applications/graphics/write_stylus { };
>  
> +  wlc = with python3Packages; toPythonApplication wlc;

I would make this specific to an application
```suggestion
  wlc = callPackage  ../tools/misc/wlc { };
```
