From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 21.06.1 -> 22.01.0
Date: Thu, 27 Jan 2022 15:33:53 +0000
Message-ID: <149570.rc793729971@nixpkgs.nixlore.dev>
In-Reply-To: <149570.rc790287970@nixpkgs.nixlore.dev>
References: <149570@nixpkgs.nixlore.dev> <149570.rc790287970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149570#discussion_r793729971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -34,13 +34,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "poppler-${suffix}";
> -  version = "21.06.1"; # beware: updates often break cups-filters build, check texlive and scribusUnstable too!
> +  version = "21.12.0"; # beware: updates often break cups-filters build, check texlive and scribusUnstable too!

Yes, https://github.com/NixOS/nixpkgs/pull/149570#issuecomment-988943501. They are also mentioned in `passthru.tests`.
