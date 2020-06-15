From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 17:10:24 +0000
Message-ID: <90245.rc440323576@nixpkgs.nixlore.dev>
In-Reply-To: <90245.rc440244043@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev> <90245.rc440244043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#discussion_r440323576
X-GitHub-Login: Thra11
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

Hmm. That looks like a good example of terrible rendering 😮: Prose, rendered in a fixed width font, with hard line breaks, but also word wrapping which wraps the last few words of each line on my screen (dependent on window and font sizes).

For some reason, [this mahoosive longDescription](https://github.com/NixOS/nixpkgs/blob/af3c1000a4c519348a527a07497646c915a01857/pkgs/data/fonts/oxygenfonts/default.nix#L20) appears as "Not specified" on the [packages site](https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable&query=oxygenfonts).
