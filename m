From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Wed, 23 Feb 2022 19:47:08 +0000
Message-ID: <153228.rc813258694@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc797074777@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc797074777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r813258694
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, libqt5pas
> +, qt5
> +, widgetset ? "qt5"
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "doublecmd";
> +  version = "1.0.2";

Applied in https://github.com/NixOS/nixpkgs/pull/153228/commits/600a14b34a9c339c283a82ad585bc79a01596f95
