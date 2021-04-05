From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:54:07 +0000
Message-ID: <108366.rc607379800@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.7695f80fa588@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.7695f80fa588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qmenumodel/default.nix b/pkgs/desktops/lomiri/qmenumodel/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    substituteInPlace libqmenumodel/src/qmenumodel.pc.in \
> +      --replace '@CMAKE_INSTALL_LIBDIR@' 'lib' \
> +      --replace '@CMAKE_INSTALL_INCLUDEDIR@' 'include'
> +  '';
> +
> +  nativeBuildInputs = [ cmake cmake-extras dbus-test-runner ];
> +
> +  buildInputs = [ qtbase qtdeclarative qtquickcontrols2 ];

Missing meta.
