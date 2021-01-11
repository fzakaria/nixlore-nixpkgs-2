From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-schema-for-humans: 0.27.0 -> 0.27.1
Date: Mon, 11 Jan 2021 22:52:49 +0000
Message-ID: <109053.rc555391287@nixpkgs.nixlore.dev>
In-Reply-To: <109053.patch.e917e5d15cb6@nixpkgs.nixlore.dev>
References: <109053@nixpkgs.nixlore.dev> <109053.patch.e917e5d15cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109053#discussion_r555391287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
> @@ -4,23 +4,15 @@
> [...]
> -    sha256 = "1r40i192z6aasil5vsgcgp5yvx392dhhqnfc2qxbxvpja6l3p6p2";
> +    sha256 = "0d2a4a2lcqssr5g9rmc76f86nkqc9grixh507vzc9fi1h3gbi765";
>    };
>  
> -  patches = [ (fetchurl {
> -    url = "https://github.com/coveooss/json-schema-for-humans/commit/1fe2e2391da5a796204fd1889e4a11a53f83f7c9.patch";
> -    sha256 = "0kpydpddlg0rib9snl8albhbrrs6d3ds292gpgpg7bdpqrwamdib";
> -  }) (fetchurl {

Missed that in the review but in the future please use fetchpatch instead of fetchurl.

Also please remove fetchurl from inputs.
