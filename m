From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 19 Dec 2023 00:28:16 +0000
Message-ID: <181866.rc1430779360@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1378130821@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1378130821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1430779360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/faun/default.nix b/pkgs/development/libraries/audio/faun/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [
> +    libpulseaudio
> +    libvorbis
> +  ];
> +
> +  configurePhase = ''
> +    patchShebangs .

Do we just need to to patchShebang the configure script or anything else? It is always nice if we can avoid the . for all files.
