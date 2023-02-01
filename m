From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morewaita-icon-theme: init at 42.3
Date: Wed, 01 Feb 2023 23:42:06 +0000
Message-ID: <214057.rc1093855204@nixpkgs.nixlore.dev>
In-Reply-To: <214057@nixpkgs.nixlore.dev>
References: <214057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214057#discussion_r1093855204
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/morewaita-icon-theme/default.nix b/pkgs/data/icons/morewaita-icon-theme/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An Adwaita style extra icons theme for Gnome Shell.";
> +    homepage = "https://github.com/somepaulo/MoreWaita";
> +    license = with licenses; [gpl3];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [pkosel];

Please add yourself to the maintainer list in a separate commit before this one.
