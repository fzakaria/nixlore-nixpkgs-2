From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noaa-apt: init at 1.2.0
Date: Sat, 29 Aug 2020 14:22:52 +0000
Message-ID: <96519.rc479654437@nixpkgs.nixlore.dev>
In-Reply-To: <96519.rc479613575@nixpkgs.nixlore.dev>
References: <96519@nixpkgs.nixlore.dev> <96519.rc479613575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96519#discussion_r479654437
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/noaa-apt/default.nix b/pkgs/applications/radio/noaa-apt/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    cp $src/debian/noaa-apt.png $out/share/icons/hicolor/48x48/apps/
> +    cp $src/debian/noaa-apt.svg $out/share/icons/hicolor/scalable/apps/
> +  '';
> +
> +  meta = with lib; {
> +    description = "NOAA APT image decoder.";
> +    homepage = "http://noaa-apt.mbernardi.com.ar/";
> +    license = licenses.gpl3;

Done.
