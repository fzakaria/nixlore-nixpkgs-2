From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 01 Nov 2022 11:28:53 +0000
Message-ID: <195473.rc1010331549@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1010331549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
> @@ -0,0 +1,166 @@
> [...]
> +  src = fetchurl {
> +    url = "https://api.snapcraft.io/api/v1/snaps/download/pOBIoZ2LrCB3rDohMxoYGnbN14EHOgD7_${rev}.snap";
> +    sha512 = "1209b956822d8bb661daa2c88616bed403ec26dc22c6b866cecff59235c56112284c2f99aa06352fc0df6fcd15225a6ad60afd3b4ff4d7b948ab83e70ab31a71";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper wrapGAppsHook squashfsTools ];
> +
> +  dontStrip = true;

Why do we need this?
