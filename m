From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basex: 8.6.6 -> 9.4.3
Date: Sat, 24 Oct 2020 23:17:54 +0000
Message-ID: <100040.rc511524416@nixpkgs.nixlore.dev>
In-Reply-To: <100040.rc511524306@nixpkgs.nixlore.dev>
References: <100040@nixpkgs.nixlore.dev> <100040.rc511524306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100040#discussion_r511524416
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/basex/default.nix b/pkgs/tools/text/xml/basex/default.nix
> @@ -25,23 +25,15 @@ stdenv.mkDerivation rec {
> [...]
> -    rm -f "$out"/bin/*.bat
> +    rm ./bin/*.bat
>  
> -    # Move some top-level stuff to $out/share/basex (unclutter $out)
> -    mkdir -p "$out/share/basex"
> -    mv "$out"/*.txt "$out/share/basex/"
> -    mv "$out"/webapp "$out/share/basex/"
> +    mkdir -p $out/share/basex" "$out/share/applications"

The details of the failed builds here show the same problem (it's really unfortunate that they're shown in grey): 
![image](https://user-images.githubusercontent.com/26806/97095457-84bee180-1657-11eb-9962-765e8345ca3b.png)
