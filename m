From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 19 Feb 2021 13:41:30 +0000
Message-ID: <104712.rc579192987@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.4aa87f083472@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.4aa87f083472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r579192987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29197,6 +29197,8 @@ in
>  
>    prow = callPackage ../applications/networking/cluster/prow { };
>  
> +  security-wordlists = callPackage ../tools/security/wordlists {};

```suggestion
  security-wordlists = callPackage ../tools/security/wordlists { };
```
