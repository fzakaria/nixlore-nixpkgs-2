From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remodel: init at 0.10.0
Date: Sun, 31 Jul 2022 19:01:51 +0000
Message-ID: <181756.rc934026628@nixpkgs.nixlore.dev>
In-Reply-To: <181756.patch.bb0c489414ae@nixpkgs.nixlore.dev>
References: <181756@nixpkgs.nixlore.dev> <181756.patch.bb0c489414ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181756#discussion_r934026628
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20768,6 +20768,8 @@ with pkgs;
>  
>    randomx = callPackage ../development/libraries/randomx { };
>  
> +  remodel = callPackage ../development/tools/remodel { };

```suggestion
  remodel = callPackage ../development/tools/remodel {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
