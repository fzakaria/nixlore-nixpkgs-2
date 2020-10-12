From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.2 -> 0.6.3
Date: Mon, 12 Oct 2020 14:32:04 +0000
Message-ID: <100257.rc503337021@nixpkgs.nixlore.dev>
In-Reply-To: <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev> <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257#discussion_r503337021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -2,8 +2,8 @@
> [...]
>  
> -  version = "0.6.2";
> -  sha256 = "05niv9rivd3j3cwcx3n3vjr85wr0l5i76giq9n54d2vdwmn8qjib";
> +  version = "0.6.3";
> +  hash = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
>  
>    bees = stdenv.mkDerivation {
>      pname = "bees";

```suggestion
    pname = "bees";
    version = "0.6.3";
```
