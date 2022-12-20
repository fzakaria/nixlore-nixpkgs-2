From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Tue, 20 Dec 2022 13:33:33 +0000
Message-ID: <206688.rc1053321742@nixpkgs.nixlore.dev>
In-Reply-To: <206688.rc1053266638@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.rc1053266638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1053321742
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  NIX_LDFLAGS = lib.optionals stdenv.isDarwin [ "-framework" "AppKit" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Minimalistic, blazing-fast, and extendable prompt for bash and zsh";
> +    homepage = "https://github.com/aaqaishtyaq/iay";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];

Sure, I will remove this line. I could only test it on these 3 specific platforms/arch.
