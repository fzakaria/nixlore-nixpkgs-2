From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pamix: fix pending upstream inclusion for ncurses-6.3
Date: Sat, 11 Dec 2021 05:49:00 +0000
Message-ID: <148945.rc767093610@nixpkgs.nixlore.dev>
In-Reply-To: <148945.patch.b48d89d3270e@nixpkgs.nixlore.dev>
References: <148945@nixpkgs.nixlore.dev> <148945.patch.b48d89d3270e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148945#discussion_r767093610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pamix/default.nix b/pkgs/applications/audio/pamix/default.nix
> @@ -13,6 +13,21 @@ stdenv.mkDerivation rec {
>      sha256 = "1d44ggnwkf2gff62959pj45v3a2k091q8v154wc5pmzamam458wp";
>    };
>  
> +  patches = [
> +    # Fix pending upstream inclusion for ncurses-6.3 support:
> +    #  https://github.com/patroclos/PAmix/pull/73

```suggestion
    # ncurses-6.3 support, included in next release
```
