From: "rofrol" <rofrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: attribute 'gtk3' missing
Date: Tue, 30 Nov 2021 17:44:49 +0000
Message-ID: <141088.c982870387@nixpkgs.nixlore.dev>
In-Reply-To: <141088@nixpkgs.nixlore.dev>
References: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088#issuecomment-982870387
X-GitHub-Login: rofrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the link @jtojnar  posted:

```nix
{
        default = if versionAtLeast config.home.stateVersion "19.09" then
          pkgs.firefox
        else
          pkgs.firefox-unwrapped;
}
```

Can this issue be closed? Maybe issue opened on home manager repo?
