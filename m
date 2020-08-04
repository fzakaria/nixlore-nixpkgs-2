From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Tue, 04 Aug 2020 19:54:34 +0000
Message-ID: <94661.rc465294005@nixpkgs.nixlore.dev>
In-Reply-To: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r465294005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7310,6 +7310,8 @@ in {
>  
>    inflect = callPackage ../development/python-modules/inflect { };
>  
> +  iterfzf = callPackage ../development/python-modules/iterfzf { };

incase a `fzf` package gets added to python scope
```suggestion
  iterfzf = callPackage ../development/python-modules/iterfzf {
    inherit (pkgs) fzf;
  };
```
