From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdk-aac: fix the license
Date: Mon, 25 Sep 2023 21:34:13 +0000
Message-ID: <257338.rc1336410327@nixpkgs.nixlore.dev>
In-Reply-To: <257338.rc1336404188@nixpkgs.nixlore.dev>
References: <257338@nixpkgs.nixlore.dev> <257338.rc1336404188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257338#discussion_r1336410327
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -481,6 +481,10 @@ in mkLicense lset) ({
>      free = false;
>    };
>  
> +  fraunhofer-fdk = {
> +    fullName = "Software License for The Fraunhofer FDK AAC Codec Library";

Done, though i'm not sure if adding a new commit is the best way to do this or if i should rewrite the commit to have had the correct info in the first place...
