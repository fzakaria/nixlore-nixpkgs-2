From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mlvwm: init at 0.9.3
Date: Wed, 28 Jul 2021 12:32:20 +0000
Message-ID: <131576.rc678255870@nixpkgs.nixlore.dev>
In-Reply-To: <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
References: <131576@nixpkgs.nixlore.dev> <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131576#discussion_r678255870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/mlvwm/default.nix b/pkgs/applications/window-managers/mlvwm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      is an FVWM descendant created by Takashi Hasegawa
> +      in 1997 while studying at Nagoya University and
> +      was written entirely in the C programming language.
> +      As its name implies, it attempts to emulate the
> +      pre-Mac OS X Macintosh look and feel in its layout and window design.
> +    '';
> +
> +    platforms = platforms.linux;

```suggestion
    license = licenses.mit;
    longDescription = ''
      MLVWM or Macintosh-Like Virtual Window Manager,
      is an FVWM descendant created by Takashi Hasegawa
      in 1997 while studying at Nagoya University and
      was written entirely in the C programming language.
      As its name implies, it attempts to emulate the
      pre-Mac OS X Macintosh look and feel in its layout and window design.
    '';
    platforms = platforms.linux;
```
