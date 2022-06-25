From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 13:14:11 +0000
Message-ID: <178526.rc906680272@nixpkgs.nixlore.dev>
In-Reply-To: <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906680272
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9977,6 +9977,8 @@ with pkgs;
>  
>    reftools = callPackage ../development/tools/reftools { };
>  
> +  regpg = callPackage ../tools/security/regpg { };

```suggestion
  regpg = callPackage ../tools/security/regpg {
    inherit (perlPackages) TextMarkdown;
  };
```
