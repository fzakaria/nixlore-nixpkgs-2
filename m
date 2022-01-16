From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: add OpenOfficeOODoc perl module as dependency
Date: Sun, 16 Jan 2022 09:53:22 +0000
Message-ID: <155116.rc785416265@nixpkgs.nixlore.dev>
In-Reply-To: <155116.patch.960ef9fe0312@nixpkgs.nixlore.dev>
References: <155116@nixpkgs.nixlore.dev> <155116.patch.960ef9fe0312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155116#discussion_r785416265
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -75,10 +75,12 @@ stdenv.mkDerivation rec {
> [...]
>        Gtk3
>        LocaleGettext
> +      OpenOfficeOODoc
>        PerlMagick
>        TextCSV
>        XMLParser
>        XMLSimple
> +      XMLTwig

Is this a dependency of AMC or OpenOfficeOODoc?
