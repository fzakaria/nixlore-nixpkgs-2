From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openethereum: 3.2.5 -> 3.2.6
Date: Tue, 18 May 2021 01:12:42 +0000
Message-ID: <123159.rc633962948@nixpkgs.nixlore.dev>
In-Reply-To: <123159.patch.cf2c6ae013e0@nixpkgs.nixlore.dev>
References: <123159@nixpkgs.nixlore.dev> <123159.patch.cf2c6ae013e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123159#discussion_r633962948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
> @@ -12,16 +12,16 @@
>  
>  rustPlatform.buildRustPackage.override { stdenv = stdenv; } rec {

```suggestion
rustPlatform.buildRustPackage rec {
```

Can we potentially rebuilding rust?
