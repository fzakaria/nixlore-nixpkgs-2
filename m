From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Thu, 02 Jun 2022 11:02:48 +0000
Message-ID: <171640.rc887829469@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc883190796@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc883190796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r887829469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -115,6 +115,7 @@ in stdenv.mkDerivation rec {
>      libwebp
>      libheif
>      python
> +    python2.pkgs.pygtk

That does not really say much. Maybe something like “Duplicated here because python.withPackages does not expose the dev output with pkg-config files”
