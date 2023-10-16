From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geticons: init at 1.2.2
Date: Mon, 16 Oct 2023 07:08:29 +0000
Message-ID: <260642.rc1360205715@nixpkgs.nixlore.dev>
In-Reply-To: <260642.r1679257277@nixpkgs.nixlore.dev>
References: <260642@nixpkgs.nixlore.dev> <260642.r1679257277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260642#discussion_r1360205715
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5484,6 +5484,8 @@ with pkgs;
>  
>    gdu = callPackage ../tools/system/gdu { };
>  
> +  geticons = callPackage ../by-name/ge/geticons/package.nix { };
> +

```suggestion
```
Packages found in the named-based structure do not need to be explicitly added to the `top-level/all-packages.nix` file unless they require overriding the default value of an implicit attribute.
