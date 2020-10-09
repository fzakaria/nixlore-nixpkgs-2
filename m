From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zombietrackergps: init at 1.01
Date: Fri, 09 Oct 2020 19:48:48 +0000
Message-ID: <98689.rc502640194@nixpkgs.nixlore.dev>
In-Reply-To: <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
References: <98689@nixpkgs.nixlore.dev> <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98689#discussion_r502640194
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24566,6 +24566,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  zombietrackergps = qt514.callPackage ../applications/gis/zombietrackergps { };

```suggestion
  zombietrackergps = libsForQt514.callPackage ../applications/gis/zombietrackergps { };
```
