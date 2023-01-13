From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 13:55:39 +0000
Message-ID: <209733.rc1069489801@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069489801
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  fetchFromGitHub,
> +  makeDesktopItem,
> +  writeText,
> +  cmake,
> +  wrapQtAppsHook,
> +  libusb1,
> +  libyamlcpp,
> +  libsForQt5,

since you're using `libsForQt5.callPackage`, you can/should add `qtlocation`, `qtserialport` etc here directly.
