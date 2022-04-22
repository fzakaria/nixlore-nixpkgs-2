From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Fri, 22 Apr 2022 20:32:42 +0000
Message-ID: <169312.rc856550163@nixpkgs.nixlore.dev>
In-Reply-To: <169312.patch.dcf4c8e7b947@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.patch.dcf4c8e7b947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r856550163
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -219,6 +219,8 @@ with pkgs;
>  
>    fission = callPackage ../development/tools/fission { };
>  
> +  apko = callPackage ../development/tools/apko { };

```suggestion
  apko = callPackage ../development/tools/apko { };
```
`apko` was added to `BUILD SUPPORT` section instead of `DEVELOPMENT / TOOLS` (as it is in `development/tools/` folder)
Also should respect alphabetical order.
