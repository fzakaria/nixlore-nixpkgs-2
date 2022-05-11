From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Wed, 11 May 2022 13:43:00 +0000
Message-ID: <168414.rc870319496@nixpkgs.nixlore.dev>
In-Reply-To: <168414.rc849429921@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev> <168414.rc849429921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#discussion_r870319496
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/professional.nix b/pkgs/tools/networking/burpsuite/professional.nix
> @@ -42,8 +41,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://portswigger.net/burp/";
>      downloadPage = "https://portswigger.net/burp/freedownload";
>      license = licenses.unfree;
> -    platforms = jdk11.meta.platforms;
> +    platforms = openjdk.meta.platforms;
>      hydraPlatforms = [];
> -    maintainers = with maintainers; [ bennofs ];
> +    maintainers = with maintainers; [ madonius ];

@ckiee as @bennofs does not maintain the professional version, I am unsure whether this would be correct.
