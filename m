From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castty: init at 2020-11-10
Date: Sat, 24 Apr 2021 10:44:12 +0000
Message-ID: <120478.rc619642552@nixpkgs.nixlore.dev>
In-Reply-To: <120478.patch.526bbf80cb1c@nixpkgs.nixlore.dev>
References: <120478@nixpkgs.nixlore.dev> <120478.patch.526bbf80cb1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120478#discussion_r619642552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1231,6 +1231,8 @@ in
>  
>    inherit (nodePackages) castnow;
>  
> +  castty = callPackage ../tools/misc/castty {};

```suggestion
  castty = callPackage ../tools/misc/castty { };
```
