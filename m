From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Tue, 29 Nov 2022 11:38:44 +0000
Message-ID: <201413.rc1034641294@nixpkgs.nixlore.dev>
In-Reply-To: <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1034641294
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -661,6 +661,61 @@ rec {
> [...]
> +
> +    Type: mesonBool :: string -> bool -> string
> +
> +     @param condition The condition to be made true or false
> +     @param flag The controlling flag of the condition
> +
> +     Example:
> +       mesonBool hardened true

This `hardened` should be `"hardened"`
