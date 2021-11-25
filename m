From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 15:20:51 +0000
Message-ID: <147367.rc756978301@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756978301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "The iNav flight control system configuration tool";
> +    longDescription = ''
> +      A crossplatform configuration tool for the iNav flight control system.
> +      Various types of aircraft are supported by the tool and by iNav, e.g.
> +      quadcopters, hexacopters, octocopters and fixed-wing aircraft.
> +    '';
> +    homepage    = "https://github.com/iNavFlight/inav/wiki";
> +    license     = licenses.gpl3;

gpl3Only or gpl3Plus?
