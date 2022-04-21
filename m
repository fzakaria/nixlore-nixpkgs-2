From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wifi: init 0.3.5
Date: Thu, 21 Apr 2022 13:22:04 +0000
Message-ID: <168917.rc855179290@nixpkgs.nixlore.dev>
In-Reply-To: <168917.rc851680670@nixpkgs.nixlore.dev>
References: <168917@nixpkgs.nixlore.dev> <168917.rc851680670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168917#discussion_r855179290
X-GitHub-Login: rhoriguchi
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

They were running without defining `doCheck = true`. I've added it.
