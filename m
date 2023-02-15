From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Wed, 15 Feb 2023 13:16:50 +0000
Message-ID: <187303.rc1107112744@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1086248998@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1086248998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1107112744
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        --prefix PATH : "${lib.makeBinPath [ argyllcms ]}" \
> +        --prefix PYTHONPATH : "$PYTHONPATH" \
> +        --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "DisplayCAL Modernization Project (Migrated to Python 3)";

📢 The old Python 2.x version used this description.

> Display Calibration and Characterization powered by Argyll CMS

Though **I would suggest** using sentence case over random capital letters: _Display calibration and characterization powered by Argyll CMS_
