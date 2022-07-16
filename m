From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_smartmon: init at 1.0.1
Date: Sat, 16 Jul 2022 20:02:37 +0000
Message-ID: <181162.rc922716016@nixpkgs.nixlore.dev>
In-Reply-To: <181162.rc922704263@nixpkgs.nixlore.dev>
References: <181162@nixpkgs.nixlore.dev> <181162.rc922704263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181162#discussion_r922716016
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/smartmon.nix b/pkgs/servers/monitoring/nagios/plugins/smartmon.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo   = "check_smartmon";
> +    rev    = "07b14b8eae3c0f2f6193eca5c208708422cfff32";
> +    sha256 = "18120zi0xr1vwza80n8gcjciklk7jgg7w4cnghnnbxrcirv33fih";
> +  };
> +
> +  buildInputs = [ (python2.withPackages (pp: [ pp.psutil ]))
> +                  smartmontools
> +                ];

Fortunately, check_smartmon has been maintained. I updated the package with a new repository and updated to Python 3.
