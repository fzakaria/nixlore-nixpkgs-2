From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: fix cross
Date: Tue, 02 Nov 2021 05:36:15 +0000
Message-ID: <144093.rc740732267@nixpkgs.nixlore.dev>
In-Reply-To: <144093.patch.b969e95b60e7@nixpkgs.nixlore.dev>
References: <144093@nixpkgs.nixlore.dev> <144093.patch.b969e95b60e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144093#discussion_r740732267
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
>  
>  
>    nativeBuildInputs = [
> +    glib

Do we need glib in buidlInputs? I was able to remove it and the package still built (it does appear to be needed in nativeBuildInputs, however)
