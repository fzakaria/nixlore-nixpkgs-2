From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Tue, 22 Sep 2020 12:52:30 +0000
Message-ID: <98452.rc492707736@nixpkgs.nixlore.dev>
In-Reply-To: <98452.rc492704827@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev> <98452.rc492704827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#discussion_r492707736
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -29,7 +29,7 @@
>      "amcrest" = ps: with ps; [ ha-ffmpeg ]; # missing inputs: amcrest
>      "ampio" = ps: with ps; [ ]; # missing inputs: asmog
>      "android_ip_webcam" = ps: with ps; [ ]; # missing inputs: pydroid-ipcam
> -    "androidtv" = ps: with ps; [ ]; # missing inputs: adb-shell[async] androidtv[async] pure-python-adb
> +    "androidtv" = ps: with ps; [ adb-shell ]; # missing inputs: androidtv[async] pure-python-adb

Okay, I'll exclude this change from the PR. I also plan on packaging the other 2 libraries as well.
