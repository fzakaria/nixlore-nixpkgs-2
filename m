From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdegraphics-thumbnailers: hardcode Ghostscript path
Date: Tue, 26 Sep 2023 07:52:48 +0000
Message-ID: <257112.rc1336783199@nixpkgs.nixlore.dev>
In-Reply-To: <257112.patch.f2c59d3401ee@nixpkgs.nixlore.dev>
References: <257112@nixpkgs.nixlore.dev> <257112.patch.f2c59d3401ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257112#discussion_r1336783199
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdegraphics-thumbnailers/default.nix b/pkgs/applications/kde/kdegraphics-thumbnailers/default.nix
> @@ -11,4 +11,13 @@ mkDerivation {
>    };
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [ karchive kio libkexiv2 libkdcraw kdegraphics-mobipocket ];
> +
> +  patches = [
> +    # Hardcode patches to Ghostscript so PDF thumbnails work OOTB.

patches -> paths?
