From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: init at 1.7.2
Date: Mon, 22 Mar 2021 00:09:22 +0000
Message-ID: <106919.rc598361754@nixpkgs.nixlore.dev>
In-Reply-To: <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
References: <106919@nixpkgs.nixlore.dev> <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106919#discussion_r598361754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1161,6 +1161,9 @@ in
>  
>    sedutil = callPackage ../tools/security/sedutil { };
>  
> +  echidna = haskell.lib.justStaticExecutables
> +    (haskellPackages.callPackage ../tools/security/echidna { });

```suggestion
  echidna = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../tools/security/echidna { });
```
