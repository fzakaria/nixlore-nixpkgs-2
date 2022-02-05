From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 05 Feb 2022 09:50:31 +0000
Message-ID: <141883.rc800040825@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc797609816@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc797609816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r800040825
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma-for-qt6/default.nix b/pkgs/tools/misc/qarma-for-qt6/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, qt5compat
> +, pkg-config
> +, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
> +}:
> +
> +mkDerivation rec {
> +  pname = "qarma";
> +  version = "2021-10-05";

its not "unstable" ... the maintainer just does not make new releases https://github.com/luebking/qarma/issues/31
