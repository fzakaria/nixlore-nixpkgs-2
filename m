From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: 1.1.0 -> 1.2.0
Date: Thu, 23 Jun 2022 12:06:16 +0000
Message-ID: <178336.rc904937470@nixpkgs.nixlore.dev>
In-Reply-To: <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
References: <178336@nixpkgs.nixlore.dev> <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178336#discussion_r904937470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -28,21 +29,27 @@ let
>  
>    owrx_connector = stdenv.mkDerivation rec {
>      pname = "owrx_connector";
> -    version = "0.5.0";
> +    version = "dev-20211214";

```suggestion
    version = "unstable-2021-12-14";
```
