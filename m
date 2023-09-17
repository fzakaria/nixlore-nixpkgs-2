From: "rsoeldner" <rsoeldner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle-2022 -> isabelle-2023
Date: Sun, 17 Sep 2023 17:36:11 +0000
Message-ID: <255257.rc1328121740@nixpkgs.nixlore.dev>
In-Reply-To: <255257.rc1327479981@nixpkgs.nixlore.dev>
References: <255257@nixpkgs.nixlore.dev> <255257.rc1327479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255257#discussion_r1328121740
X-GitHub-Login: rsoeldner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -56,18 +56,18 @@ in stdenv.mkDerivation (finalAttrs: rec {
> [...]
> -        sha256 = "1ih4gykkp1an43qdgc5xzyvf30fhs0dah3y0a5ksbmvmjsfnxyp7";
> +        sha256 = "sha256-Go4ZCsDz5gJ7uWG5VLrNJOddMPX18G99FAadpX53Rqg=";
>        }
>      else
>        fetchurl {
>          url = "https://isabelle.in.tum.de/website-${dirname}/dist/${dirname}_linux_arm.tar.gz";
> -        hash = "sha256-qI/BR/KZwLjnkO5q/yYeW4lN4xyUe78VOM2INC/Z/io=";
> +        hash = "09s4cwygz465pmyqlf799a0mbbmlzhqj75xnk7raphqa92rp2g2g";

```
nix-prefetch-url https://isabelle.in.tum.de/website-Isabelle2023/dist/Isabelle2023_linux_arm.tar.gz
path is '/nix/store/5d85d8dhss9mja44kw7g8lrv16k8gsqh-Isabelle2023_linux_arm.tar.gz'
09s4cwygz465pmyqlf799a0mbbmlzhqj75xnk7raphqa92rp2g2g
```

same for 
```
nix-prefetch-url https://isabelle.in.tum.de/website-Isabelle2023/dist/Isabelle2023_macos.tar.gz
path is '/nix/store/my2ccy7ydcjhwi8d1avcfiz6hd5a185s-Isabelle2023_macos.tar.gz'
1x6pcngibmxsn27x1m6nmrm9gfz2ysg0j0l7jgzqsd675bcrcm6i
```
