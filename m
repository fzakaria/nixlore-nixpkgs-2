From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: init at 1.6
Date: Fri, 05 Mar 2021 07:08:00 +0000
Message-ID: <115159.rc588075858@nixpkgs.nixlore.dev>
In-Reply-To: <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
References: <115159@nixpkgs.nixlore.dev> <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115159#discussion_r588075858
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/catgirl/default.nix b/pkgs/applications/networking/irc/catgirl/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "0shg02zidqqmvywqqsaazlgg9rd5lhhrvjx6n0lzmdfaawxywciv";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ncurses libressl man ctags ];
> +
> +  meta = with lib; {
> +    homepage = "https://git.causal.agency/catgirl/about/";
> +    license = lib.licenses.gpl3;

See line 13 (`with lib`)

```suggestion
    license = licenses.gpl3Plus;
```

The header in the source file says:

```text
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 ```
