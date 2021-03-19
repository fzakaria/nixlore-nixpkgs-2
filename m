From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: 1.05 -> 1.06
Date: Fri, 19 Mar 2021 22:19:29 +0000
Message-ID: <116963.rc598002418@nixpkgs.nixlore.dev>
In-Reply-To: <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
References: <116963@nixpkgs.nixlore.dev> <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116963#discussion_r598002418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -8,10 +7,10 @@
> [...]
>    pname = "inchi";
> -  version = "1.05";
> +  version = "1.06";
>    src = fetchurl {
> -    url = "http://www.inchi-trust.org/download/105/INCHI-1-SRC.zip";
> -    sha1 = "e3872a46d58cb321a98f4fd4b93a989fb6920b9c";
> +    url = "http://www.inchi-trust.org/download/106/INCHI-1-SRC.zip";
> +    sha1 = "z9y3pm78yv4kfhxmg3c78f0ssak9xg09";

I think sha1 is adviced to be no longer be used. Can we switch to sha256?
