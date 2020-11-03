From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:10:59 +0000
Message-ID: <102668.rc516985175@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516985175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5183,6 +5185,8 @@ in {
>  
>    pymc3 = callPackage ../development/python-modules/pymc3 { };
>  
> +  pymd4c = callPackage ../development/python-modules/pymd4c { };

```suggestion
  pymd4c = callPackage ../development/python-modules/pymd4c {
    inherit (pkgs) pkg-config;
  };
```
