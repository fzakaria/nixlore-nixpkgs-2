From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 22:03:41 +0000
Message-ID: <259784.rc1349784182@nixpkgs.nixlore.dev>
In-Reply-To: <259784.rc1349780389@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.rc1349780389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349784182
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "seife";
> +    repo = name;
> +    rev = "0f61dc9";
> +    hash = "sha256-eBvzalWT3xI8+uNns0/ZyRes91ePpj0beKb8UBVqo0E=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ autoconf automake libX11 libXrandr ];

Now using `autoreconfHook` instead of listing `autoconf` and `automake` explicitly, as per https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349780159
