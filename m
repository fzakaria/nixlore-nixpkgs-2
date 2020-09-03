From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint.python.pkgs.octoprint-dashboard: init at 1.13.0
Date: Thu, 03 Sep 2020 22:36:23 +0000
Message-ID: <96688.rc483289514@nixpkgs.nixlore.dev>
In-Reply-To: <96688.patch.4746456a64f8@nixpkgs.nixlore.dev>
References: <96688@nixpkgs.nixlore.dev> <96688.patch.4746456a64f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96688#discussion_r483289514
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -252,4 +252,43 @@ in {
> [...]
> +
> +    meta = with stdenv.lib; {
> +      description = "A dashboard for Octoprint";
> +      homepage = "https://github.com/StefanCohen/OctoPrint-Dashboard";
> +      license = licenses.agpl3;
> +      maintainers = with maintainers; [ j0hax ];
> +    };
> +  };

This should be its own commit:

`octoprint.python.pkgs.octoprint-dashboard: init at 1.13.0`
