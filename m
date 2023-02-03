From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysimdjson: 5.0.2
Date: Fri, 03 Feb 2023 01:33:57 +0000
Message-ID: <212882.rc1095258626@nixpkgs.nixlore.dev>
In-Reply-To: <212882.patch.4621b133ea64@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev> <212882.patch.4621b133ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882#discussion_r1095258626
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8768,6 +8768,8 @@ self: super: with self; {
>  
>    pysigset = callPackage ../development/python-modules/pysigset { };
>  
> +  pysimdjson = callPackage ../development/python-modules/pysimdjson { };
> + 
>    pysimplegui = callPackage ../development/python-modules/pysimplegui { };

```suggestion
  pysimdjson = callPackage ../development/python-modules/pysimdjson { };

  pysimplegui = callPackage ../development/python-modules/pysimplegui { };
```
