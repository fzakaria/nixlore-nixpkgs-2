From: "balacij" <balacij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails during start
Date: Mon, 25 Sep 2023 18:11:47 +0000
Message-ID: <137349.c1734238293@nixpkgs.nixlore.dev>
In-Reply-To: <137349@nixpkgs.nixlore.dev>
References: <137349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137349#issuecomment-1734238293
X-GitHub-Login: balacij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, except without the UI. It just refuses to play anything and gives me no feedback. Running through the terminal shows the same gnutls notes. Running in X11, Wayland, deleting <.cache/.config>/spotify, running with `--no-sandbox`, adding the below snippet, all don't work. Using `spot` works fine, just missing a few features.
```nix
  networking.extraHosts = ''
    104.199.65.124  ap-gew4.spotify.com
  '';
```
