From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Sat, 07 May 2022 05:43:23 +0000
Message-ID: <171160.rc867307903@nixpkgs.nixlore.dev>
In-Reply-To: <171160.rc866626198@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.rc866626198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867307903
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "fdw";
> +    repo = "rofi-rbw";
> +    rev = "0.5.0";
> +    sha256 = "sha256-EU0rpBEiUB2/jlowq7Dr6r8iY002vWxNGoKlTP+ZyzQ=";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.configargparse ];
> +

https://github.com/NixOS/nixpkgs/blob/94c97dfa94876f455c3eacd48ae1a9d0b24d5daa/pkgs/development/python-modules/nutils/default.nix#L12
