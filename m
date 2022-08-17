From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectra: init at 1.0.1
Date: Wed, 17 Aug 2022 15:26:51 +0000
Message-ID: <187056.rc948102074@nixpkgs.nixlore.dev>
In-Reply-To: <187056.patch.7002f2f3c8c8@nixpkgs.nixlore.dev>
References: <187056@nixpkgs.nixlore.dev> <187056.patch.7002f2f3c8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187056#discussion_r948102074
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35593,6 +35593,8 @@ with pkgs;
>  
>    refind = callPackage ../tools/bootloaders/refind { };
>  
> +  spectra = callPackage ../development/libraries/spectra {};

```suggestion
  spectra = callPackage ../development/libraries/spectra { };
```
