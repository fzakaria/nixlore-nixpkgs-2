From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melody: init at 2.2.1
Date: Mon, 14 Sep 2020 20:55:09 +0000
Message-ID: <97995.rc488214311@nixpkgs.nixlore.dev>
In-Reply-To: <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
References: <97995@nixpkgs.nixlore.dev> <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97995#discussion_r488214311
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melody/default.nix b/pkgs/applications/audio/melody/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    chmod +x meson/post_install.py
> +    patchShebangs meson/post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A music player for listening to local music files, online radio and Audio CD's - Designed for elementary OS";
> +    homepage = "https://anufrij.org/melody";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
Using ``gpl3`` is deprecated. The source seems to hint that GPL3 or later are acceptable licenses.
