From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 09 Jan 2023 09:04:05 +0000
Message-ID: <181866.rc1064406576@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1064406576
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    icon = "xu4";
> +    comment = "Ultima IV engine";
> +    desktopName = "xu4";
> +    categories = [ "Game" ];
> +  })];
> +
> +  meta = with lib; {
> +    homepage = "http://xu4.sourceforge.net/";

```suggestion
    homepage = "https://xu4.sourceforge.net/";
```
