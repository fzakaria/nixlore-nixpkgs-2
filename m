From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 17:44:25 +0000
Message-ID: <100066.rc503443773@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc503442459@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc503442459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503443773
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -61,7 +70,7 @@ stdenv.mkDerivation rec {
>    base = callPackage ./base.nix {
>      inherit versions stable baseName;
>      inherit wxGTK python wxPython;
> -    inherit debug withI18n withOCCT oceSupport ngspiceSupport scriptingSupport;
> +    inherit debug withI18n withOCCT withOCE withNgspice withScripting;

Or, better to keep the interface the same, hence using OCCT?
