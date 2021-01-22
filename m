From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Fri, 22 Jan 2021 08:44:33 +0000
Message-ID: <109735.rc562472738@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r562472738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -154,6 +154,8 @@ in
>  
>    bacnet-stack = callPackage ../tools/networking/bacnet-stack {};
>  
> +  breakpad = callPackage ../development/misc/breakpad {};

```suggestion
  breakpad = callPackage ../development/misc/breakpad { };
```
