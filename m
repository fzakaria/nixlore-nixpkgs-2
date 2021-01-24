From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ike-scan: init at 1.9.4
Date: Sun, 24 Jan 2021 02:07:05 +0000
Message-ID: <107314.rc563224852@nixpkgs.nixlore.dev>
In-Reply-To: <107314.patch.c784a01944c2@nixpkgs.nixlore.dev>
References: <107314@nixpkgs.nixlore.dev> <107314.patch.c784a01944c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107314#discussion_r563224852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ike-scan/default.nix b/pkgs/tools/security/ike-scan/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    autoconf
> +    automake
> +    openssl
> +  ];
> +
> +  preConfigure = ''
> +    aclocal
> +    autoreconf -s -i

Please try autoreconfHook.
