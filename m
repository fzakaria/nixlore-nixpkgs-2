From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] c-ares: 1.15.0 -> 1.17.1
Date: Fri, 20 Nov 2020 00:18:31 +0000
Message-ID: <104329.rc527292821@nixpkgs.nixlore.dev>
In-Reply-To: <104329.patch.086df1455a10@nixpkgs.nixlore.dev>
References: <104329@nixpkgs.nixlore.dev> <104329.patch.086df1455a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104329#discussion_r527292821
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
> @@ -7,11 +7,12 @@
> [...]
> -  name = "c-ares-1.15.0";
> +  pname = "c-ares";
> +  version = "1.17.1";
>  
>    src = fetchurl {
> -    url = "https://c-ares.haxx.se/download/${name}.tar.gz";
> -    sha256 = "0lk8knip4xk6qzksdkn7085mmgm4ixfczdyyjw656c193y3rgnvc";
> +    url = "https://c-ares.haxx.se/download/${pname}-${version}.tar.gz";

you know, maybe we'd have fewer cves if we didn't fetch source code from a haxxer domain
