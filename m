From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher does not show installed apps
Date: Tue, 28 Feb 2023 02:50:55 +0000
Message-ID: <214668.c1447489599@nixpkgs.nixlore.dev>
In-Reply-To: <214668@nixpkgs.nixlore.dev>
References: <214668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214668#issuecomment-1447489599
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting my `XDG_DATA_DIRS` as follows and it somehow broke the startup of my session:

```
if [ -e "$HOME/.nix-profile/share/" ]; then
    export XDG_DATA_DIRS="$HOME/.nix-profile/share:$XDG_DATA_DIRS"
fi
```

this, however, works if I `export` on a terminal and run `ulauncher` or `dmenu`.
