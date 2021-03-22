From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-im: 0.7.0 -> 0.8.0
Date: Mon, 22 Mar 2021 00:29:44 +0000
Message-ID: <116975.rc598364835@nixpkgs.nixlore.dev>
In-Reply-To: <116975.patch.4e9627f8b13f@nixpkgs.nixlore.dev>
References: <116975@nixpkgs.nixlore.dev> <116975.patch.4e9627f8b13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116975#discussion_r598364835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sc-im/default.nix b/pkgs/applications/misc/sc-im/default.nix
> @@ -1,43 +1,71 @@
> [...]
> +, libzip
> +, ncurses
> +}:
>  
>  stdenv.mkDerivation rec {
> -  version = "0.7.0";
> +  version = "0.8.0";
>    pname = "sc-im";

```suggestion
  pname = "sc-im";
  version = "0.8.0";
```
