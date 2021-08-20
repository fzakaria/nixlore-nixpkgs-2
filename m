From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: 3.33 -> 3.34
Date: Fri, 20 Aug 2021 10:36:03 +0000
Message-ID: <134932.rc692846263@nixpkgs.nixlore.dev>
In-Reply-To: <134932.patch.5700e3d85037@nixpkgs.nixlore.dev>
References: <134932@nixpkgs.nixlore.dev> <134932.patch.5700e3d85037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134932#discussion_r692846263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -98,14 +98,6 @@ stdenv.mkDerivation rec {
>      ${pythonEnv.interpreter} ./test.py --nowaf
>    '';
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
