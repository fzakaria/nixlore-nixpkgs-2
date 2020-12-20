From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MediaElch: init at 2.8.2
Date: Sun, 20 Dec 2020 18:33:12 +0000
Message-ID: <107270.rc546412572@nixpkgs.nixlore.dev>
In-Reply-To: <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
References: <107270@nixpkgs.nixlore.dev> <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107270#discussion_r546412572
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22746,6 +22746,8 @@ in
>  
>    meh = callPackage ../applications/graphics/meh {};
>  
> +  mediaelch = libsForQt514.callPackage ../applications/misc/mediaelch { };

```suggestion
  mediaelch = libsForQt5.callPackage ../applications/misc/mediaelch { };
```
(Unless it doesn't build with 5.15.)
