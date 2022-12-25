From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Sun, 25 Dec 2022 23:20:13 +0000
Message-ID: <206150.rc1057008022@nixpkgs.nixlore.dev>
In-Reply-To: <206150.rc1057003448@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev> <206150.rc1057003448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#discussion_r1057008022
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -102,5 +102,7 @@ python3.pkgs.buildPythonApplication {
>      license = licenses.mit;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ gruve-p ];
> +    # requires libsecp256k1 < 0.2.0

Fixed in #207834
