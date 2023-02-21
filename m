From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Tue, 21 Feb 2023 15:18:07 +0000
Message-ID: <187303.rc1113209443@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1113204127@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1113204127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1113209443
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Display calibration and characterization powered by Argyll CMS (Migrated to Python 3)";
> +    homepage = "https://github.com/eoyilmaz/displaycal-py3";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ toastal ];

I can't properly test the program without the hardware, @toastal has the hardware and he personally requested me to package it.
