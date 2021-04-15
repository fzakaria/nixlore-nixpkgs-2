From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libminc: hdf5 -> hdf5_1_10
Date: Thu, 15 Apr 2021 21:29:51 +0000
Message-ID: <119572.rc614403690@nixpkgs.nixlore.dev>
In-Reply-To: <119572.patch.a7e6653290a0@nixpkgs.nixlore.dev>
References: <119572@nixpkgs.nixlore.dev> <119572.patch.a7e6653290a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119572#discussion_r614403690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15860,7 +15860,7 @@ in
>  
>    libmilter = callPackage ../development/libraries/libmilter { };
>  
> -  libminc = callPackage ../development/libraries/libminc { };
> +  libminc = callPackage ../development/libraries/libminc { hdf5 = hdf5_1_10; };

```suggestion
  libminc = callPackage ../development/libraries/libminc {
    hdf5 = hdf5_1_10;
  };
```
