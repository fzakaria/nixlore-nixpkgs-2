From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: init at unstable-2020-07-01
Date: Mon, 20 Jun 2022 11:27:34 +0000
Message-ID: <178292.rc901558988@nixpkgs.nixlore.dev>
In-Reply-To: <178292.patch.13ba5dda40aa@nixpkgs.nixlore.dev>
References: <178292@nixpkgs.nixlore.dev> <178292.patch.13ba5dda40aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178292#discussion_r901558988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "0p33wyqi27y0q1mvjv5nn6l3vvqlg6b8yd6k2l07bax670bl0q3g";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ deadbeef fftw glib gtk3 ];
> +  makeFlags = [ "gtk3" ];
> +
> +  meta = with lib; {

We prefer having `meta` as the last attribute, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
