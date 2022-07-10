From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtag-remote-server: init at unstable-2022-06-09
Date: Sun, 10 Jul 2022 17:35:50 +0000
Message-ID: <180810.rc917425739@nixpkgs.nixlore.dev>
In-Reply-To: <180810.patch.72259eaf9b32@nixpkgs.nixlore.dev>
References: <180810@nixpkgs.nixlore.dev> <180810.patch.72259eaf9b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180810#discussion_r917425739
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/jtag-remote-server/default.nix b/pkgs/development/embedded/jtag-remote-server/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "917d8d298423ba1aa6e75aa92e009b7f27f74a57";
> +    hash = "sha256-Jy0OyRgn9SYpjP3HYWPvRirfxXk4/vMYvZuI3XpPtBw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libftdi1 ];
> +
> +  meta = with lib; {

Would you mind setting `meta.platforms` as well?
