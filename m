From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdlv: init at 1.8.0
Date: Sun, 25 Sep 2022 20:08:34 +0000
Message-ID: <182899.rc979451796@nixpkgs.nixlore.dev>
In-Reply-To: <182899.patch.a1d5c22e959a@nixpkgs.nixlore.dev>
References: <182899@nixpkgs.nixlore.dev> <182899.patch.a1d5c22e959a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182899#discussion_r979451796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24844,6 +24844,8 @@ with pkgs;
>  
>    ginkgo = callPackage ../development/tools/ginkgo { };
>  
> +  gdlv = callPackage ../development/tools/gdlv { };

```suggestion
  gdlv = callPackage ../development/tools/gdlv {
    inherit (darwin.apple_sdk.frameworks) CoreFoundation;
  };
```
