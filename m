From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: init 0.5.0
Date: Sun, 14 Aug 2022 13:21:51 +0000
Message-ID: <151216.rc945289571@nixpkgs.nixlore.dev>
In-Reply-To: <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
References: <151216@nixpkgs.nixlore.dev> <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151216#discussion_r945289571
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32415,6 +32415,8 @@ with pkgs;
>  
>    bastet = callPackage ../games/bastet { };
>  
> +  beancount-ing-diba = callPackage ../applications/office/beancount/beancount-ing-diba.nix { };

```suggestion
  beancount-ing-diba = callPackage ../applications/office/beancount/beancount-ing-diba.nix {
    inherit (python3Packages) buildPythonApplication;
  };
```
