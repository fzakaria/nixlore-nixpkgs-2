From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Mon, 28 Dec 2020 20:13:21 +0000
Message-ID: <103412.rc549473726@nixpkgs.nixlore.dev>
In-Reply-To: <103412.patch.30c226693856@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.patch.30c226693856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r549473726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6116,6 +6116,8 @@ in {
>  
>    queuelib = callPackage ../development/python-modules/queuelib { };
>  
> +  qutip = callPackage ../development/python-modules/qutip { };

```suggestion
  qutip = callPackage ../development/python-modules/qutip {
    inherit (pkgs.llvmPackages) openmp;
  };
```
