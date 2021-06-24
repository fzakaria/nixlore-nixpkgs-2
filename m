From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 15:22:14 +0000
Message-ID: <127863.rc658048537@nixpkgs.nixlore.dev>
In-Reply-To: <127863.rc657842794@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev> <127863.rc657842794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r658048537
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hid/default.nix b/pkgs/development/python-modules/hid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-9hsDgvN6M0vIuoYEvIS5SHXuT1lPu6+CssOz6CeIP8E=";
> +  };
> +
> +  propagatedBuildInputs = [ hidapi ];
> +
> +  checkInputs = [ nose ];
> +
> + postPatch = lib.optionalString stdenv.isLinux ''

I can't know for sure.
The code looks for DLLs, DYLIBs and SOs by searching them directly by filename.
