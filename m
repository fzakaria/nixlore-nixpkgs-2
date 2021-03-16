From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 20:59:06 +0000
Message-ID: <116544.rc595536047@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.f7aa41d98c87@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.f7aa41d98c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595536047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
> @@ -42,6 +44,8 @@ stdenv.mkDerivation rec {
>      libxcb
>      libxkbcommon
>      xwayland
> +    libdrm
> +    scdoc

Isn't it to be in nativeBuildInputs?

(Also, it would be interesting to put list elements one per line. But I digress.)
