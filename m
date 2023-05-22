From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 22 May 2023 05:33:22 +0000
Message-ID: <215561.rc1199974917@nixpkgs.nixlore.dev>
In-Reply-To: <215561.patch.7735e9b13843@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.patch.7735e9b13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1199974917
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix b/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
> @@ -29,5 +33,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/magnetophon/constant-detune-chorus";
>      license = lib.licenses.gpl3;
>      maintainers = [ lib.maintainers.magnetophon ];
> +    # ERROR3 : n is NaN in an Interval
> +    broken = true;

Remove, maybe? Or will this be fixed in the future?
