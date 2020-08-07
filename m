From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 22:00:44 +0000
Message-ID: <94892.rc467303644@nixpkgs.nixlore.dev>
In-Reply-To: <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467303644
X-GitHub-Login: infinisil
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

SPDX is a [license list](https://spdx.org/licenses/), and this license is not part of it, so it doesn't have any SPDX ID. Same for the other `spdxId`s
