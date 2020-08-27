From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kbounce: init 20.04.3
Date: Thu, 27 Aug 2020 15:27:41 +0000
Message-ID: <93840.rc478505890@nixpkgs.nixlore.dev>
In-Reply-To: <93840.patch.ef279759b6fc@nixpkgs.nixlore.dev>
References: <93840@nixpkgs.nixlore.dev> <93840.patch.ef279759b6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93840#discussion_r478505890
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalzium.nix b/pkgs/applications/kde/kalzium.nix
> @@ -0,0 +1,26 @@
> [...]
> +    platforms = platforms.linux;
> +  };
> +  nativeBuildInputs = [
> +    extra-cmake-modules
> +  ];
> +  buildInputs = [
> +    qtscript
> +    #avogadro

Is this dependency needed?
