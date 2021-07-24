From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-indicator: init at 1.0.1
Date: Sat, 24 Jul 2021 08:06:23 +0000
Message-ID: <131303.rc675966517@nixpkgs.nixlore.dev>
In-Reply-To: <131303.rc675964508@nixpkgs.nixlore.dev>
References: <131303@nixpkgs.nixlore.dev> <131303.rc675964508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131303#discussion_r675966517
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-indicator/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-indicator/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-CdA/aUu+CmCRbVBKpJGydicqFQa/rEsLWS3MBKlH2/M=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ glib intltool libappindicator-gtk2 libtool pidgin ];
> +
> +  meta = {
> +    description = "A AppIndicator/KStatusNotifierItem Plugin for Pidgin";

I mean its not clear which should be used. An does not work with KStatusNotifierItem. Seems like either choice is valid to me.
