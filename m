From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: fix build
Date: Tue, 10 May 2022 14:45:24 +0000
Message-ID: <172334.rc869331048@nixpkgs.nixlore.dev>
In-Reply-To: <172334.patch.fd8414512baa@nixpkgs.nixlore.dev>
References: <172334@nixpkgs.nixlore.dev> <172334.patch.fd8414512baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172334#discussion_r869331048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -11,14 +11,14 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "gimx";
> -  version = "8.0";
> +  version = "8.0-58d2098";

```suggestion
  version = "unstable-2021-08-31";
```
