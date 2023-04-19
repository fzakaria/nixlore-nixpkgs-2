From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Wed, 19 Apr 2023 02:13:00 +0000
Message-ID: <226690.rc1170734247@nixpkgs.nixlore.dev>
In-Reply-To: <226690.rc1169948427@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev> <226690.rc1169948427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#discussion_r1170734247
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/whatsapp-emoji/default.nix b/pkgs/data/fonts/whatsapp-emoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "dmlls";
> +    repo = pname;
> +    sha256 = "sha256-AYdyNZYskBNT3v2wl+M0BAYi5piwmrVIDfucSZ3nfTE=";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];

> AFAIK this is the default.

This is not enforced outside `configurePhase`. Indeed you can deadgrep the Nixpkgs tree and find this.
