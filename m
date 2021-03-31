From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credslayer: init at 0.1.2
Date: Wed, 31 Mar 2021 09:03:14 +0000
Message-ID: <118127.rc604722254@nixpkgs.nixlore.dev>
In-Reply-To: <118127.patch.2abffbc84f3c@nixpkgs.nixlore.dev>
References: <118127@nixpkgs.nixlore.dev> <118127.patch.2abffbc84f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118127#discussion_r604722254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -275,6 +275,8 @@ in
>  
>    creddump = callPackage ../tools/security/creddump {};
>  
> +  credslayer = callPackage ../tools/security/credslayer {};

```suggestion
  credslayer = callPackage ../tools/security/credslayer { };
```
