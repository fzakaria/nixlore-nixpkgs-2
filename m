From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Tue, 15 Dec 2020 08:43:32 +0000
Message-ID: <104704.rc543150901@nixpkgs.nixlore.dev>
In-Reply-To: <104704.rc529001243@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.rc529001243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r543150901
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    openssl.dev
> +    perl
> +  ];
> +
> +  buildInputs = runtimeDeps;
> +
> +  installPhase = ''
> +    for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do

Thanks @wez. I added the install instructions although I'm not sure how to verify any of them. Maybe someone else jumps in or we can fix it up subsequently.
