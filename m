From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfwbar: init at `v1.0_beta11`
Date: Mon, 15 May 2023 14:25:52 +0000
Message-ID: <232048.rc1193922577@nixpkgs.nixlore.dev>
In-Reply-To: <232048.rc1193905920@nixpkgs.nixlore.dev>
References: <232048@nixpkgs.nixlore.dev> <232048.rc1193905920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232048#discussion_r1193922577
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  gtk-layer-shell,
> +  libpulseaudio,
> +  libmpdclient,
> +  libxkbcommon,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "sfwbar";
> +  version = "v1.0_beta11";

No, the package seems to have a whole bunch of beta releases and nothing else.

See: https://github.com/LBCrion/sfwbar/releases
