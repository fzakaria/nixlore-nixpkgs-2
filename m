From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sat, 08 Aug 2020 22:31:44 +0000
Message-ID: <94892.rc467510789@nixpkgs.nixlore.dev>
In-Reply-To: <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467510789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,90 @@
> [...]
> +      x86_64-darwin = rec {
> +        systemTag =  "nix-darwin";
> +        capitalized = systemTag;
> +        ext = "ttc";
> +        fontFile = "Apple%20Color%20Emoji.ttc";
> +        name = "joypixels-apple-color-emoji.ttc";
> +      };
> +      x86_64-linux = rec {

Could this be made generic? There are more and more people who use NixOS on ARM devices (e.g. `aarch64-linux`). Similarly Apple is switching to ARM too.
