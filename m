From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Wed, 14 Dec 2022 20:36:00 +0000
Message-ID: <205478.rc1048949528@nixpkgs.nixlore.dev>
In-Reply-To: <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1048949528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11324,6 +11324,11 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  russ = callPackage ../applications/networking/feedreaders/russ {
> +    inherit (xorg) libxcb;

We removed most of these a while ago.

```suggestion
```
