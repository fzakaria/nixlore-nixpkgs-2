From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: 1.05 -> 1.06
Date: Fri, 19 Mar 2021 22:20:09 +0000
Message-ID: <116963.rc598002648@nixpkgs.nixlore.dev>
In-Reply-To: <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
References: <116963@nixpkgs.nixlore.dev> <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116963#discussion_r598002648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -51,8 +50,8 @@ stdenv.mkDerivation {
>    postInstall =
>      let
>        src-doc = fetchurl {
> -        url = "http://www.inchi-trust.org/download/105/INCHI-1-DOC.zip";
> -        sha1 = "2f54y0san34v01c215kk0cigzsn76js5";
> +        url = "http://www.inchi-trust.org/download/106/INCHI-1-DOC.zip";
> +        sha1 = "vkrwg76wh6m5dv9y6igv1q1k2qjpp722";

Same as above and this should be moved to a let in before mkDerivation.
