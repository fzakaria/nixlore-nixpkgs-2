From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 02:15:19 +0000
Message-ID: <215228.rc1099568206@nixpkgs.nixlore.dev>
In-Reply-To: <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1099568206
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4376,6 +4378,8 @@ self: super: with self; {
>  
>    hpccm = callPackage ../development/python-modules/hpccm { };
>  
> +  HPI = callPackage ../development/python-modules/HPI { };

```suggestion
  hpi = callPackage ../development/python-modules/hpi { };
```
