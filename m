From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: 2.17.0 -> 2.18.0
Date: Wed, 09 Dec 2020 12:58:47 +0000
Message-ID: <106428.rc539285302@nixpkgs.nixlore.dev>
In-Reply-To: <106428.patch.9d22a8b60c00@nixpkgs.nixlore.dev>
References: <106428@nixpkgs.nixlore.dev> <106428.patch.9d22a8b60c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106428#discussion_r539285302
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipmiview/default.nix b/pkgs/applications/misc/ipmiview/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";
> -    sha256 = "14cl9jhp2wvv5dgv4akkp75nqjz21f6j9pi6743s3rp298rpj095";

Could you move this hash change in the previous commit where the version is bumped? I am also OK with squashing the two commits together.
