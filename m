From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Thu, 31 Dec 2020 09:18:20 +0000
Message-ID: <92708.rc550437377@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc550429906@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc550429906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r550437377
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,37 +1,23 @@
> [...]
> -  name = "freeimage-3.18.0";
> +  pname = "freeimage";
> +  version = "unstable-r1859-3.19.0";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/freeimage/FreeImage3180.zip";
> -    sha256 = "1z9qwi9mlq69d5jipr3v2jika2g0kszqdzilggm99nls5xl7j4zl";
> +  src = fetchsvn {

freeimage builds fine, but imv is still building, so I don't know if imv works. I changed that and rebased.
