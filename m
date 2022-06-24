From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: init at 0.10.1
Date: Fri, 24 Jun 2022 22:24:53 +0000
Message-ID: <178898.rc906441762@nixpkgs.nixlore.dev>
In-Reply-To: <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
References: <178898@nixpkgs.nixlore.dev> <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178898#discussion_r906441762
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pixelorama/default.nix b/pkgs/applications/editors/pixelorama/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p .local/share/godot/
> +    ln -s "${godot-export-templates}/share/godot/templates" ".local/share/godot/templates"
> +    mkdir -p build
> +    godot-headless -v --export "Linux/X11 64-bit" ./build/pixelorama
> +    godot-headless -v --export-pack "Linux/X11 64-bit" ./build/pixelorama.pck
> +  '';
> +
> +  installPhase = ''

Please run the pre- and postInstall phases
