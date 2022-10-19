From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 19 Oct 2022 20:39:43 +0000
Message-ID: <193551.rc999913239@nixpkgs.nixlore.dev>
In-Reply-To: <193551.rc993800945@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.rc993800945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r999913239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pdisk/default.nix b/pkgs/tools/system/pdisk/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pdisk";
> +  version = "0.9";
> +
> +  src = fetchzip {
> +    url = "https://opensource.apple.com/tarballs/pdisk/pdisk-${lib.versions.minor version}.tar.gz";

Sigh, complicated. How about we just keep it like it is right now.
