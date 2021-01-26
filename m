From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Tue, 26 Jan 2021 08:06:30 +0000
Message-ID: <110831.rc564314434@nixpkgs.nixlore.dev>
In-Reply-To: <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r564314434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    gcc main.c -o byrd $(pkg-config --libs --cflags vte-2.91 libconfig)
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 0755 -t $out/bin byrd
> +  '';
> +}

Missing meta.
