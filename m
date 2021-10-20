From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: init at 1.0.4
Date: Wed, 20 Oct 2021 09:21:56 +0000
Message-ID: <142058.rc732578322@nixpkgs.nixlore.dev>
In-Reply-To: <142058.patch.6e575758b2e5@nixpkgs.nixlore.dev>
References: <142058@nixpkgs.nixlore.dev> <142058.patch.6e575758b2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142058#discussion_r732578322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, meteor_demodulator ? true
> +, radio ? true
> +, weather_sat_decoder ? true
> +# Misc
> +, discord_presence ? true
> +, frequency_manager ? true
> +, recorder ? true
> +, rigctl_server ? true

Why do we need a gazillion options? Is there any scenario where you would want to disable any of those libraries? Why not enable all or most of them by default without any options.
