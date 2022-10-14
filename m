From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watt-toolkit: init at 2.8.4
Date: Fri, 14 Oct 2022 16:02:47 +0000
Message-ID: <194741.rc995915998@nixpkgs.nixlore.dev>
In-Reply-To: <194741.patch.4bafeb91d333@nixpkgs.nixlore.dev>
References: <194741@nixpkgs.nixlore.dev> <194741.patch.4bafeb91d333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194741#discussion_r995915998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watt-toolkit/default.nix b/pkgs/applications/misc/watt-toolkit/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    zlib
> +    libcxx
> +    fontconfig
> +    icu
> +    openssl
> +    libX11
> +  ];
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper copyDesktopItems ];

native goes before buildInputs
