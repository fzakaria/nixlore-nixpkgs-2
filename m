From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 15:06:10 +0000
Message-ID: <90245.rc440244043@nixpkgs.nixlore.dev>
In-Reply-To: <90245.patch.b4308f8a3316@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev> <90245.patch.b4308f8a3316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#discussion_r440244043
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

Typo, there should be a `.` instead of a `,` before `This`.

This `longDescription` seems very long indeed, and the long lines are hard to review. Maybe break them up? But I have no idea how this would affect rendering.
