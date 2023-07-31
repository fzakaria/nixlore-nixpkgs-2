From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 18:30:44 +0000
Message-ID: <245677.rc1279721953@nixpkgs.nixlore.dev>
In-Reply-To: <245677.patch.1d410781774c@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.patch.1d410781774c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1279721953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10259,6 +10259,8 @@ with pkgs;
>  
>    linux-exploit-suggester = callPackage ../tools/security/linux-exploit-suggester { };
>  
> +  linux-gpib = callPackage ../applications/science/electronics/linux-gpib/linux-gpib-user { };

```suggestion
  linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
```
we could shorten this to this or like this but adding another directory is not necessary here

```suggestion
  linux-gpib = callPackage ../applications/science/electronics/linux-gpib/linux-gpib-user.nix { };
```
