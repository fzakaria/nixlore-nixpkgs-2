From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-launcher-desktop: init at 1.5.4
Date: Wed, 07 Sep 2022 04:15:22 +0000
Message-ID: <163182.rc964365280@nixpkgs.nixlore.dev>
In-Reply-To: <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
References: <163182@nixpkgs.nixlore.dev> <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163182#discussion_r964365280
X-GitHub-Login: sikmir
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

It's  default, see https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram
