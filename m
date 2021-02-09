From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 22:30:10 +0000
Message-ID: <112591.rc573293698@nixpkgs.nixlore.dev>
In-Reply-To: <112591.patch.94f90e8c2c4e@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev> <112591.patch.94f90e8c2c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#discussion_r573293698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseeffects-legacy/default.nix b/pkgs/applications/audio/pulseeffects-legacy/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  # https://github.com/NixOS/nixpkgs/issues/86131
> +  BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
> +  BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
> +
> +  meta = with lib; {
> +    description = "Limiter, compressor, reverberation, equalizer and auto volume effects for Pulseaudio applications";
> +    homepage = "https://github.com/wwmm/pulseeffects";
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
