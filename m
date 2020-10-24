From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 12:46:49 +0000
Message-ID: <101446.rc511436525@nixpkgs.nixlore.dev>
In-Reply-To: <101446.patch.ec38b50c6779@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev> <101446.patch.ec38b50c6779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#discussion_r511436525
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ptcollab/default.nix b/pkgs/applications/audio/ptcollab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, qmake
> +, qtbase
> +, qtmultimedia
> +, libvorbis
> +}:
> +
> +mkDerivation rec {

`rec` is not needed now, but I guess you put it because it will be when switching to a release
