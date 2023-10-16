From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 16 Oct 2023 12:05:27 +0000
Message-ID: <250792.rc1360554957@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.177e36be7fde@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.177e36be7fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1360554957
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12446,6 +12446,8 @@ with pkgs;
>  
>    rkflashtool = callPackage ../tools/misc/rkflashtool { };
>  
> +  rkvm = callPackage ../tools/misc/rkvm { };

Maybe use `pkgs/by-name`? See [RFC 0140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md)
