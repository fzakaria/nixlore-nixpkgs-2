From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hopper: 4.5.29 -> 5.5.3; libffi_3_3: init
Date: Thu, 05 May 2022 06:08:38 +0000
Message-ID: <169857.rc865579064@nixpkgs.nixlore.dev>
In-Reply-To: <169857.patch.0d03ca8d0cda@nixpkgs.nixlore.dev>
References: <169857@nixpkgs.nixlore.dev> <169857.patch.0d03ca8d0cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169857#discussion_r865579064
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -66,6 +64,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace "$out/share/applications/hopper-${rev}.desktop" \
>        --replace "Exec=/opt/hopper-${rev}/bin/Hopper" "Exec=$out/bin/hopper"
>    '';
> +    #ln -s ${lib.getLib libffi}/lib/libffi.so $out/lib/libffi.so.6

Stray comment?
