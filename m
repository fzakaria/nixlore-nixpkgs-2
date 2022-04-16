From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wifi: init 0.3.5
Date: Sat, 16 Apr 2022 23:12:56 +0000
Message-ID: <168917.rc851680670@nixpkgs.nixlore.dev>
In-Reply-To: <168917.patch.515b89802eea@nixpkgs.nixlore.dev>
References: <168917@nixpkgs.nixlore.dev> <168917.patch.515b89802eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168917#discussion_r851680670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wifi/default.nix b/pkgs/development/python-modules/wifi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      inherit wirelesstools;
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pbkdf2
> +  ];
> +

Please run tests.
