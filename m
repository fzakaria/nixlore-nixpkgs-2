From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sat, 16 Jan 2021 09:23:25 +0000
Message-ID: <94661.rc558830899@nixpkgs.nixlore.dev>
In-Reply-To: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r558830899
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7310,6 +7310,10 @@ in {
>  
>    inflect = callPackage ../development/python-modules/inflect { };
>  
> +  iterfzf = callPackage ../development/python-modules/iterfzf {
> +    inherit (pkgs) fzf;
> +  };

You can omit the `inherit` (it will be automatically passed):
```nix
  iterfzf = callPackage ../development/python-modules/iterfzf { };
```
