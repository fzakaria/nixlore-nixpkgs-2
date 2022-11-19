From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Sat, 19 Nov 2022 15:53:39 +0000
Message-ID: <201413.rc1027108715@nixpkgs.nixlore.dev>
In-Reply-To: <201413.rc1027022232@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.rc1027022232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1027108715
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -661,6 +661,40 @@ rec {
> [...]
> +     Example:
> +       mesonFeature docs true
> +       => "-Ddocs=enabled"
> +       mesonFeature savage false
> +       => "-Dsavage=disabled"
> +  */
> +  mesonFeature = feature: flag:
> +    "-D${feature}=${if flag then "enabled" else "disabled"}";

I like it, but `mesonPleaseINeedAGoodNameForThis`.
