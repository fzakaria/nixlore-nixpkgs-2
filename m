From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Tue, 10 Oct 2023 02:55:06 +0000
Message-ID: <229810.rc1351276139@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1351276139
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,38 +1,102 @@
> [...]
> +  version = "5.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "zcash";
>      repo  = "zcash";
>      rev = "v${version}";
> -    hash = "sha256-XGq/cYUo43FcpmRDO2YiNLCuEQLsTFLBFC4M1wM29l8=";
> +    hash = "sha256-wx4uT3/ASnZTdDIsD1oKXNsZAcnBl7MvaRsdc784gbY=";

5.7.0 source:

```suggestion
    hash = "sha256-iQH3a2D7/ut2kC2NfXRj7VG60PqQduvBOAMl+thotM8=";
```
