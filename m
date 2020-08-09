From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sun, 09 Aug 2020 08:32:50 +0000
Message-ID: <94892.rc467554461@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467510789@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467510789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467554461
X-GitHub-Login: toonn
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

Maybe branching on system is clearer? I only used the attrset approach because people had me switch from branches to such attrsets when I made the wire-desktop expression darwin-compatible.
