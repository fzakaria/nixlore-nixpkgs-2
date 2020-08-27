From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kbounce: init 20.04.3
Date: Thu, 27 Aug 2020 15:44:07 +0000
Message-ID: <93840.rc478517526@nixpkgs.nixlore.dev>
In-Reply-To: <93840.rc478505890@nixpkgs.nixlore.dev>
References: <93840@nixpkgs.nixlore.dev> <93840.rc478505890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93840#discussion_r478517526
X-GitHub-Login: freezeboy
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

Currently I didn't succeed compiling kalzium with avogadro support (dont really know what it does in fact, just saw the reference in the CMakeLists.txt)

Do you want me to remove the reference ?
