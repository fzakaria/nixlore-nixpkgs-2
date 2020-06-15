From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 17:53:13 +0000
Message-ID: <90245.rc440346892@nixpkgs.nixlore.dev>
In-Reply-To: <90245.rc440244043@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev> <90245.rc440244043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#discussion_r440346892
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alegreya-sans/default.nix b/pkgs/data/fonts/alegreya-sans/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  sha256 = "07yi9viil2k4hrw18525cc9apcz9ynk1vsinc5n7snwnky2mj97y";
> +
> +  meta = with lib; {
> +    description = "Humanist sans serif family with a calligraphic feeling";
> +    longDescription = ''
> +      Alegreya Sans is a humanist sans serif family with a calligraphic feeling that conveys a dynamic and varied rhythm, This gives a pleasant feeling to readers of long texts.

True. Just not using monospace would go a long way I guess. Maybe open an issue or PR over at [nixos-homepage](https://github.com/NixOS/nixos-homepage)?
