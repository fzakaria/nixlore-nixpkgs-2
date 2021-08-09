From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 0.8.87 -> 0.8.98
Date: Mon, 09 Aug 2021 11:36:00 +0000
Message-ID: <133086.rc685117361@nixpkgs.nixlore.dev>
In-Reply-To: <133086.rc684748933@nixpkgs.nixlore.dev>
References: <133086@nixpkgs.nixlore.dev> <133086.rc684748933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133086#discussion_r685117361
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  yarn2nix-moretea.mkYarnPackage rec {
> -  version = "0.8.87";
> +  version = "0.8.98";
>  
>    src = fetchzip {
> -    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-0.8.87.tgz";
> -    sha256 = "1jb65pvbld83mdjdb4f4z2brqsdh3b1mvnjdhbllcsn35m705cp5";
> +    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-0.8.98.tgz";

valid point, but out of scope for this pr. this is just a minor version bump.

if you want, you could have a look at the update-script... i think `pkgs/common-updater/scripts/update-source-version` would be a good place to start. :slightly_smiling_face:
