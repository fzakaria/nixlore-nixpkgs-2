From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifeed: init at 0.2.1
Date: Sun, 21 Aug 2022 17:54:14 +0000
Message-ID: <187599.rc950879949@nixpkgs.nixlore.dev>
In-Reply-To: <187599.patch.e2b04b01574d@nixpkgs.nixlore.dev>
References: <187599@nixpkgs.nixlore.dev> <187599.patch.e2b04b01574d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187599#discussion_r950879949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11591,6 +11591,10 @@ with pkgs;
>  
>    tuir = callPackage ../applications/misc/tuir { };
>  
> +  tuifeed = callPackage ../applications/networking/feedreaders/tuifeed {
> +    inherit (darwin.appkle_sdk.frameworks) Security;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Security;
```
