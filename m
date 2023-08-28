From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Mon, 28 Aug 2023 04:35:06 +0000
Message-ID: <249765.rc1306896949@nixpkgs.nixlore.dev>
In-Reply-To: <249765.rc1306695603@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.rc1306695603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1306896949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/honk.nix b/nixos/tests/honk.nix
> @@ -0,0 +1,31 @@
> [...]
> +        passwordFile = "${pkgs.writeText "honk-password" "secure"}";
> +        servername = "servername";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()

Fixed
