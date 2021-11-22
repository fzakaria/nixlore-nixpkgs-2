From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gometer: init at 5.2.0
Date: Mon, 22 Nov 2021 18:06:03 +0000
Message-ID: <145540.rc754520594@nixpkgs.nixlore.dev>
In-Reply-To: <145540.rc754367341@nixpkgs.nixlore.dev>
References: <145540@nixpkgs.nixlore.dev> <145540.rc754367341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145540#discussion_r754520594
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gometer/default.nix b/pkgs/applications/misc/gometer/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl, rpmextract, wrapGAppsHook, nwjs }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gometer";
> +  version = "5.2.0";
> +
> +  src = fetchurl {
> +    url = "https://golance.com/api/v1/tracker/download/linux/64/rpm";

Ready, changed the url.
