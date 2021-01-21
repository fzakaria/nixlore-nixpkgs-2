From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 13:36:51 +0000
Message-ID: <110336.rc561884997@nixpkgs.nixlore.dev>
In-Reply-To: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561884997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6613,6 +6613,8 @@ in {
>  
>    relatorio = callPackage ../development/python-modules/relatorio { };
>  
> +  remctl = callPackage ../development/python-modules/remctl { };

```suggestion
  remctl = callPackage ../development/python-modules/remctl {
    inherit (pkgs) remctl;
  };
```
