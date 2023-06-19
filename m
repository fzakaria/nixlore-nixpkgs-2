From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 19 Jun 2023 22:38:09 +0000
Message-ID: <238378.rc1234531154@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1234531154
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40805,4 +40805,16 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  libvoikko = callPackage ../development/libraries/libvoikko/default.nix { };

```suggestion
  libvoikko = callPackage ../development/libraries/libvoikko { };
```
