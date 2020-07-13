From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 16:37:37 +0000
Message-ID: <93029.rc453781437@nixpkgs.nixlore.dev>
In-Reply-To: <93029.rc453389187@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.rc453389187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453781437
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];
> +
> +  buildInputs = [ libXxf86vm ];
> +
> +  installPhase = ''
> +    install gammy -Dt $out/bin/

Good idea, done.
