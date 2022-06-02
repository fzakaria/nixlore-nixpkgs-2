From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Thu, 02 Jun 2022 05:25:36 +0000
Message-ID: <171640.rc887569046@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc883190796@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc883190796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r887569046
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -115,6 +115,7 @@ in stdenv.mkDerivation rec {
>      libwebp
>      libheif
>      python
> +    python2.pkgs.pygtk

Done
