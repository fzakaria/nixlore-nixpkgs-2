From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ftgl: 2.1.3-rc5 -> 2.4.0; cimg: 2.9.6 -> 2.9.7; dialog: 1.3-2210306 -> 1.3-2210324; docutils: 0.16 -> 0.17.1; fme: refactor
Date: Tue, 27 Apr 2021 11:16:15 +0000
Message-ID: <120625.rc621110260@nixpkgs.nixlore.dev>
In-Reply-To: <120625.patch.9066cb97fe27@nixpkgs.nixlore.dev>
References: <120625@nixpkgs.nixlore.dev> <120625.patch.9066cb97fe27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120625#discussion_r621110260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fme/default.nix b/pkgs/applications/misc/fme/default.nix
> @@ -1,33 +1,56 @@
> [...]
> +}:
>  
>  stdenv.mkDerivation rec {
> -
>    pname = "fme";
>    version = "1.1.3";
>  
>    src = fetchurl {

Please use fetchFromGitHub.
