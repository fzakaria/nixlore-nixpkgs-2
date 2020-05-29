From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Fri, 29 May 2020 22:44:50 +0000
Message-ID: <89186.rc432771380@nixpkgs.nixlore.dev>
In-Reply-To: <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432771380
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ pkg-config meson ];
> +  buildInputs = [ cmake git mpd_clientlib ninja ];
> +
> +  buildFlags = ''
> +    -Dbuildtype=release
> +  '';
> +
> +  meta = {

Could use `with stdenv.lib;` here and not have it below
