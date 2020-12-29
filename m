From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metamath: 0.193 -> 0.194
Date: Tue, 29 Dec 2020 03:51:27 +0000
Message-ID: <107785.rc549558307@nixpkgs.nixlore.dev>
In-Reply-To: <107785.patch.ed299a44e00c@nixpkgs.nixlore.dev>
References: <107785@nixpkgs.nixlore.dev> <107785.patch.ed299a44e00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107785#discussion_r549558307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -1,16 +1,18 @@
> [...]
>  
> -stdenv.mkDerivation {
> +let
> +  version = "0.194";
> +in stdenv.mkDerivation {
>    pname = "metamath";
> -  version = "0.193";
> +  inherit version;

```suggestion
  version = "0.194";
```
