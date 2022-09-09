From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-launcher-desktop: init at 1.5.4
Date: Fri, 09 Sep 2022 12:15:09 +0000
Message-ID: <163182.rc967004153@nixpkgs.nixlore.dev>
In-Reply-To: <163182.rc964365280@nixpkgs.nixlore.dev>
References: <163182@nixpkgs.nixlore.dev> <163182.rc964365280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163182#discussion_r967004153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sway-launcher-desktop/default.nix b/pkgs/applications/misc/sway-launcher-desktop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      in any way and can be used with just about any WM.
> +    '';
> +    homepage = "https://github.com/Biont/sway-launcher-desktop";
> +    changelog = "https://github.com/Biont/sway-launcher-desktop/releases/tag/v${version}";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mrhedgehog ];
> +    mainProgram = "${pname}";

Yes and the string interpolation is also not required. Fixing that myself.
