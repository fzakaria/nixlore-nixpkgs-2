From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Sun, 25 Apr 2021 13:37:56 +0000
Message-ID: <120128.rc619817664@nixpkgs.nixlore.dev>
In-Reply-To: <120128.rc619804596@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.rc619804596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r619817664
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/termsyn/default.nix b/pkgs/data/fonts/termsyn/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    install -m 644 -D *.psfu -t "$out/share/kbd/consolefonts"
> +    mkfontdir "$out/share/fonts"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Monospaced font based on terminus and tamsyn";
> +    homepage = "https://sourceforge.net/projects/termsyn/";
> +    license = licenses.gpl2Plus;

Although gpl2plus also covers GPLv2.0 in licenses.nix I can make the change to be more succinct.
