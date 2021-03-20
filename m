From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sat, 20 Mar 2021 23:40:58 +0000
Message-ID: <114031.rc598191250@nixpkgs.nixlore.dev>
In-Reply-To: <114031.patch.a410e5dc477f@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev> <114031.patch.a410e5dc477f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#discussion_r598191250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,65 +1,68 @@
> [...]
> -    sha256 = "0draa53xg69i5qhqym85658m45xhwkbiimaldj4sr3703rjgggq1";
> +    sha256 = "1a1py45hkh2cswi09vbf9chikgxdv9xplsmg6sv6xhdznv4j6p1j";
>    };
>  
>    nativeBuildInputs = [ python2 perl pkg-config ];
>  
>    buildInputs = [
> -    spidermonkey_38 boost icu libxml2 libpng libjpeg

Maybe we can now drop spidermonkey_38.
