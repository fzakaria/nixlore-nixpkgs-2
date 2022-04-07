From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.0.2-beta
Date: Thu, 07 Apr 2022 19:51:17 +0000
Message-ID: <166584.rc845510431@nixpkgs.nixlore.dev>
In-Reply-To: <166584.patch.d92e6a5be5b6@nixpkgs.nixlore.dev>
References: <166584@nixpkgs.nixlore.dev> <166584.patch.d92e6a5be5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166584#discussion_r845510431
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 bin/warpd $out/bin/warpd
> +  '';
> +
> +  meta = {
> +    description = "A modal keyboard-driven virtual pointer for X11.";

I think our convention is to go without the trailing end-of-sentence period.
