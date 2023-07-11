From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Tue, 11 Jul 2023 20:54:26 +0000
Message-ID: <236650.rc1260271187@nixpkgs.nixlore.dev>
In-Reply-To: <236650.rc1259634308@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.rc1259634308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1260271187
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fs2-knossos/default.nix b/pkgs/games/fs2-knossos/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    p7zip
> +    qt5.qttools.dev
> +    qt5.wrapQtAppsHook
> +    copyDesktopItems
> +    makeWrapper
> +  ];
> +
> +  propagatedBuildInputs = [

IIRC, everything just fails without these usable at runtime.
