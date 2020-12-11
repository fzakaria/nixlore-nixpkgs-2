From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Fri, 11 Dec 2020 05:40:14 +0000
Message-ID: <106465.rc540703920@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc539584007@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc539584007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r540703920
X-GitHub-Login: SuperSandro2000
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

You forgot to fix this.
