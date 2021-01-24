From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Sun, 24 Jan 2021 11:27:18 +0000
Message-ID: <110375.rc563277683@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r563277683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10691,6 +10691,9 @@ in
>    };
>  
>    crate2nix = callPackage ../development/tools/rust/crate2nix { };
> +  convco = callPackage ../development/tools/convco {

```suggestion
  crate2nix = callPackage ../development/tools/rust/crate2nix { };

  convco = callPackage ../development/tools/convco {
```
