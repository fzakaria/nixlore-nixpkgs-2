From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Tue, 21 Feb 2023 15:16:00 +0000
Message-ID: <187303.rc1113206550@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1113202373@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1113202373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1113206550
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ argyllcms ]}
> +      --prefix PYTHONPATH : $PYTHONPATH
> +    )
> +  '';
> +
> +  meta = with lib; {
> +    description = "Display calibration and characterization powered by Argyll CMS (Migrated to Python 3)";
> +    homepage = "https://github.com/eoyilmaz/displaycal-py3";

We prefer the repo URl anyway.
