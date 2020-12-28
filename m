From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 28 Dec 2020 15:03:59 +0000
Message-ID: <104658.rc549378852@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc548554672@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc548554672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r549378852
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -0,0 +1,40 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +, fcitx5
> +, lua5_3

this is needed
