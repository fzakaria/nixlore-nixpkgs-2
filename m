From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Fri, 17 Jul 2020 06:25:06 +0000
Message-ID: <93226.rc456242929@nixpkgs.nixlore.dev>
In-Reply-To: <93226.rc456034780@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.rc456034780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r456242929
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DWITH_MAGIC=${optionOnOff enableLibmagic}"
> +    "-DWITH_MATROSKA=${optionOnOff enableLibmatroska}"
> +    "-DWITH_AVCODEC=${optionOnOff enableAvcodec}"
> +    "-DWITH_EXIF=${optionOnOff enableLibexif}"
> +    "-DWITH_EXIV2=${optionOnOff enableExiv2}"
> +    "-DWITH_FFMPEGTHUMBNAILER=${optionOnOff enableFFmpegThumbnailer}"
> +    "-DWITH_INOTIFY=${optionOnOff enableInotifyTools}"
> +    "-DWITH_SYSTEMD=OFF"

> Heads up. I recall it's because it did not compile with it.

No, it compiles fine in the end (well if you add systemd as dependency, just checked back). 
It just does not finish as i did not make the necessary adaptation for the install part of the derivation concerning  the systemd service.

In any case, done as suggested.
Thanks.
