From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tla-toolbox: 1.7.0 -> 1.7.1
Date: Sun, 14 Mar 2021 07:28:22 +0000
Message-ID: <115917.rc593856287@nixpkgs.nixlore.dev>
In-Reply-To: <115917.rc592661958@nixpkgs.nixlore.dev>
References: <115917@nixpkgs.nixlore.dev> <115917.rc592661958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115917#discussion_r593856287
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
> @@ -25,14 +25,16 @@ in stdenv.mkDerivation {
>    inherit version;
>    src = fetchzip {
>      url = "https://tla.msr-inria.inria.fr/tlatoolbox/products/TLAToolbox-${version}-linux.gtk.${arch}.zip";

Does this imply a more limited platform/architecture set? aarch64?
