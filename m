From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Sun, 04 Jul 2021 19:00:22 +0000
Message-ID: <124783.rc663543681@nixpkgs.nixlore.dev>
In-Reply-To: <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r663543681
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14939,7 +14937,8 @@ in
>  
>    getdata = callPackage ../development/libraries/getdata { };
>  
> -  getdns = callPackage ../development/libraries/getdns { };
> +  inherit (callPackage ../development/libraries/getdns { })

```suggestion
  inherit (callPackages ../development/libraries/getdns { })
```
