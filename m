From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Sun, 21 Mar 2021 04:05:57 +0000
Message-ID: <114190.rc598217150@nixpkgs.nixlore.dev>
In-Reply-To: <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r598217150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  buildInputs = [ alsaLib dumb libjack2 libogg SDL2 libtheora libvorbis libXext libXxf86vm libX11 ];
> +
> +  installPhase = "install -Dm755 ags -t $out/bin";
> +
> +  meta = with lib; {
> +    description = "Adventure Game Studio runtime engine";
> +    homepage = "https://www.adventuregamestudio.co.uk/";
> +    license = licenses.artistic2;

Please add yourself as a maintainer.
