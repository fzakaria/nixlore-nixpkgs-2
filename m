From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: init at 0.3.0-alpha.37
Date: Wed, 29 Sep 2021 08:16:25 +0000
Message-ID: <139681.rc718265509@nixpkgs.nixlore.dev>
In-Reply-To: <139681.patch.c0bbde2df9ff@nixpkgs.nixlore.dev>
References: <139681@nixpkgs.nixlore.dev> <139681.patch.c0bbde2df9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139681#discussion_r718265509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/pict-rs" \
> +        --prefix PATH : "${lib.makeBinPath [ imagemagick ffmpeg exiftool ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "a simple image hosting service";

Start with a capital A.
