From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.no-title-bar: 9 -> 11, unbreak
Date: Mon, 14 Dec 2020 23:02:30 +0000
Message-ID: <106828.rc542907801@nixpkgs.nixlore.dev>
In-Reply-To: <106828.patch.b0cc66673c05@nixpkgs.nixlore.dev>
References: <106828@nixpkgs.nixlore.dev> <106828.patch.b0cc66673c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106828#discussion_r542907801
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
> @@ -2,18 +2,16 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "franglais125";
> +    owner = "poehlerj";
>      repo = "no-title-bar";
> -    rev = "v${version}";
> -    sha256 = "02zm61fg40r005fn2rvgrbsz2hbcsmp2hkhyilqbmpilw35y0nbq";
> +    rev = "V_11";

```suggestion
    rev = "V_${version}";
```
