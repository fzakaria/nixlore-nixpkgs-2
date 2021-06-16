From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:00:57 +0000
Message-ID: <127003.rc652832867@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.4cf94742880a@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.4cf94742880a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652832867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkimageview/default.nix b/pkgs/development/libraries/gtkimageview/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "gtkimageview-1.6.4";
> +  pname = "gtkimageview";
> +  version = "1.6.4";
>  
>    src = fetchurl {
> -    url = "http://trac.bjourne.webfactional.com/chrome/common/releases/${name}.tar.gz";
> +    url = "http://trac.bjourne.webfactional.com/chrome/common/releases/${pname}-${version}.tar.gz";

Does not resolve for me.
