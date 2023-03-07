From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Tue, 07 Mar 2023 20:37:45 +0000
Message-ID: <218968.rc1128557825@nixpkgs.nixlore.dev>
In-Reply-To: <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1128557825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -224,7 +219,7 @@ stdenv.mkDerivation rec {
>      downloadPage = "https://www.desy.de/~twhite/crystfel/download.html";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ pmiddend ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];

Maybe just set unix?
