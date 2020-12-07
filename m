From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ledgerwallet: init at 0.1.2
Date: Mon, 07 Dec 2020 19:02:11 +0000
Message-ID: <104506.rc537753610@nixpkgs.nixlore.dev>
In-Reply-To: <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
References: <104506@nixpkgs.nixlore.dev> <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104506#discussion_r537753610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3355,6 +3355,8 @@ in {
>  
>    ledgerblue = callPackage ../development/python-modules/ledgerblue { };
>  
> +  ledgerwallet = callPackage ../development/python-modules/ledgerwallet { };

```suggestion
  ledgerwallet = callPackage ../development/python-modules/ledgerwallet {
    inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
  };
```
