From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Fri, 11 Aug 2023 10:22:05 +0000
Message-ID: <248318.rc1291169403@nixpkgs.nixlore.dev>
In-Reply-To: <248318.patch.223a4c0414bc@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev> <248318.patch.223a4c0414bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#discussion_r1291169403
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  pkg-config,
> +  cmake,
> +  extra-cmake-modules,
> +  gettext,
> +  fcitx5,
> +}:

This format is not aligned to the convention of Nixpkgs.  However, I will not request you to change this since we do not state that in the manual and do not have a formatter yet (see RFC 101).
