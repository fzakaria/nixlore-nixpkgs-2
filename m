From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.formulaic: init at 0.5.2
Date: Thu, 16 Feb 2023 21:25:29 +0000
Message-ID: <215155.rc1109038310@nixpkgs.nixlore.dev>
In-Reply-To: <215155.patch.77517e108168@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev> <215155.patch.77517e108168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155#discussion_r1109038310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4672,6 +4674,8 @@ self: super: with self; {
>  
>    intellifire4py = callPackage ../development/python-modules/intellifire4py { };
>  
> +  interface_meta = callPackage ../development/python-modules/interface_meta { };

```suggestion
  interface-meta = callPackage ../development/python-modules/interface-meta { };
```
