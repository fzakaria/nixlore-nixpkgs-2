From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 05 Jul 2021 21:17:36 +0000
Message-ID: <129359.rc664129190@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.e4e631ebb81d@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.e4e631ebb81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664129190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/otr/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/otr/default.nix
> @@ -1,9 +1,10 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "pidgin-otr-4.0.2";
> +  pname = "pidgin-otr";
> +  version = "4.0.2";
>    src = fetchurl {
> -    url = "http://www.cypherpunks.ca/otr/${name}.tar.gz";
> +    url = "http://www.cypherpunks.ca/otr/pidgin-otr-${version}.tar.gz";

```suggestion
    url = "https://otr.cypherpunks.ca/pidgin-otr-${version}.tar.gz";
```
