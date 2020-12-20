From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: build with broadway backend
Date: Sun, 20 Dec 2020 12:59:54 +0000
Message-ID: <107211.rc546374095@nixpkgs.nixlore.dev>
In-Reply-To: <107211.rc546338260@nixpkgs.nixlore.dev>
References: <107211@nixpkgs.nixlore.dev> <107211.rc546338260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107211#discussion_r546374095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=${boolToString withGtkDoc}"
>      "-Dtests=false"
>      "-Dtracker3=${boolToString trackerSupport}"
> +    "-Dbroadway_backend=true"

Done!
