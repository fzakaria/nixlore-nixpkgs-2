From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Thu, 27 Aug 2020 16:12:25 +0000
Message-ID: <96315.rc478536001@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.ecc2c5d01234@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.ecc2c5d01234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r478536001
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -110,25 +111,29 @@ in
> [...]
> +      sha256 = "1vak4s1p4wlwzpnqfb1c2sg62q82gnjpnmqrfz8xl6bd0z55imzy";
>      };
>  
> -    buildInputs = [ cairo ];
> -    nativeBuildInputs = [ pngquant optipng which cairo pkgconfig imagemagick ]
> -                     ++ (with python3Packages; [ python fonttools nototools ]);
> +    nativeBuildInputs = [ cairo imagemagick zopfli pngquant which
> +                          pkgconfig emojiPythonEnv ];

most common formatting with multiline lists
```suggestion
    nativeBuildInputs = [
      cairo
      imagemagick
      zopfli
      pngquant
      which
      pkgconfig
      emojiPythonEnv
    ];
```
