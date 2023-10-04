From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 04 Oct 2023 13:53:07 +0000
Message-ID: <250633.rc1345837282@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1345837282
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4993,6 +4993,8 @@ self: super: with self; {
>  
>    hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
>  
> +  horizon-eda = callPackage ../development/python-modules/horizon-eda { };

```suggestion
  horizon-eda = callPackage ../development/python-modules/horizon-eda { 
    inherit (pkgs) mesa;
  };
```
