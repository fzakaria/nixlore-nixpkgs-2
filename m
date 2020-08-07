From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 22:17:50 +0000
Message-ID: <94892.rc467309720@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467303644@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467303644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467309720
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +
> +    ext = {
> +      x86_64-darwin = "ttc";
> +      x86_64-linux = "ttf";
> +    }.${system} or throwSystem;
> +
> +    joypixels-free-license = {
> +      spdxId = "LicenseRef-JoyPixels-Free-6.0";

That's not true. There's a list of standard license identifiers but SPDX is much more than that. My identifiers are to spec afaict.
