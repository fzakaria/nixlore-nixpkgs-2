From: "wez" <wez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Mon, 23 Nov 2020 21:23:57 +0000
Message-ID: <104704.rc529005450@nixpkgs.nixlore.dev>
In-Reply-To: <104704.rc528979472@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.rc528979472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r529005450
X-GitHub-Login: wez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    libGLU
> +    libGL
> +    fontconfig
> +    freetype
> +  ];
> +
> +  pname = "wezterm";
> +  version = "3bd8d8c84591f4d015ff9a47ddb478e55c231fda";

soonish; there are a few things slightly in flux in master right now!
