From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Sun, 25 Apr 2021 12:02:58 +0000
Message-ID: <120128.rc619804596@nixpkgs.nixlore.dev>
In-Reply-To: <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r619804596
X-GitHub-Login: lukegb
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

By my reading, this is gpl2Only.

(README.termsyn only mentions "Released under GPLv2 license.")
