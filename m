From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: xwayland: Fractional scaling is broken after suspend
Date: Mon, 15 Jun 2020 22:55:57 +0000
Message-ID: <90535.c644431252@nixpkgs.nixlore.dev>
In-Reply-To: <90535@nixpkgs.nixlore.dev>
References: <90535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90535#issuecomment-644431252
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos does not work for me:

```
 asbachb@nixos  ~  cat ~/.Xresources 
Xft.dpi: 96
 asbachb@nixos  ~  cat ~/.config/sway/config | grep xrd
exec xrdb -load ~/.Xresources
```

Maybe related to: https://gitlab.freedesktop.org/xorg/xserver/-/issues/731
