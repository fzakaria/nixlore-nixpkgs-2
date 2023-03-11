From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Sat, 11 Mar 2023 20:58:42 +0000
Message-ID: <215905.rc1133147028@nixpkgs.nixlore.dev>
In-Reply-To: <215905.rc1130345107@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.rc1130345107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1133147028
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -68,6 +68,7 @@ let
>            ++ lib.optional (cfg.enableGnomeExtensions or false) gnome-browser-connector
>            ++ lib.optional (cfg.enableUgetIntegrator or false) uget-integrator
>            ++ lib.optional (cfg.enablePlasmaBrowserIntegration or false) plasma5Packages.plasma-browser-integration
> +          ++ lib.optional (cfg.enableFirefoxPwa or false) firefoxpwa.unwrapped

I'm going to try that. Also it might help to mention that I am running Firefox 110.0.1, is it the same as you? Also, it seems that I am not the only one with a similar issue, so it might not be related to the way it is packaged in NixOS: https://github.com/filips123/PWAsForFirefox/issues/309.
