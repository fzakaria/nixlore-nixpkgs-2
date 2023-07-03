From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux-wayland: init at unstable-2023-02-27
Date: Mon, 03 Jul 2023 20:03:37 +0000
Message-ID: <241195.rc1251242094@nixpkgs.nixlore.dev>
In-Reply-To: <241195.rc1251159124@nixpkgs.nixlore.dev>
References: <241195@nixpkgs.nixlore.dev> <241195.rc1251159124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241195#discussion_r1251242094
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activate-linux-wayland/default.nix b/pkgs/applications/misc/activate-linux-wayland/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +    gtk-layer-shell
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/activate-linux $out/bin/activate-linux

Fixed thanks!
