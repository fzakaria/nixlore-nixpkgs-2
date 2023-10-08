From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Sun, 08 Oct 2023 18:48:01 +0000
Message-ID: <229810.rc1349760217@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1349760217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36915,9 +36915,17 @@ with pkgs;
>  
>    wownero = callPackage ../applications/blockchains/wownero { };
>  
> -  zcash = callPackage ../applications/blockchains/zcash {
> +  zcash = callPackage ../applications/blockchains/zcash rec {

```suggestion
  zcash = callPackage ../applications/blockchains/zcash {
```
