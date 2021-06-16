From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Wed, 16 Jun 2021 11:47:41 +0000
Message-ID: <93897.rc652611113@nixpkgs.nixlore.dev>
In-Reply-To: <93897.rc652119212@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev> <93897.rc652119212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#discussion_r652611113
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [ wrapQtAppsHook python3Packages.sip ];
> +
> +  buildInputs = [ qtbase ];
> +
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    wrapQtApp "$out/bin/veusz"
> +  '';

I've added a comment in the code to describe why I did this :)
