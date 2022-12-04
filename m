From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cplay-ng: init at 5.1.0
Date: Sun, 04 Dec 2022 15:25:08 +0000
Message-ID: <203911.rc1038988431@nixpkgs.nixlore.dev>
In-Reply-To: <203911.rc1038978350@nixpkgs.nixlore.dev>
References: <203911@nixpkgs.nixlore.dev> <203911.rc1038978350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203911#discussion_r1038988431
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cplay-ng/default.nix b/pkgs/applications/audio/cplay-ng/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      directories, and playlists.
> +
> +      The original cplay was started by Ulf Betlehem in 1998 and is no longer
> +      maintained. This is a rewrite that aims to stay true to the original
> +      design while evolving with a shifting environment.
> +    '';
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

I am not understanding your point. Python is the restriction per se.
And, as far as I remember, `meta.platforms` is automatically filled by `buildPythonApplication`. So, there is no need to set it except maybe for restrict it even more.
