From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 12 Dec 2020 16:01:11 +0000
Message-ID: <106465.rc541637635@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc539584007@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc539584007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r541637635
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "c14a6ad1d2b62f8d297bc4cfbcb1dcea4d99112f";
> +    sha256 = "1zkc3vk1j31n2zs5ammzv23dah7x163gfrzz222ynbkvsccrhzrk";
> +  };
> +
> +  nativeBuildInputs = [ qmake ];
> +
> +  buildInputs = [ openconnect
> +                  qtwebsockets qtwebengine ];

It's on the `globalprotect-vpn-formatting` branch as https://github.com/jerith666/nixpkgs/commit/85ee6e0c667bcbcba33ad29648be1b940879b9ca.
