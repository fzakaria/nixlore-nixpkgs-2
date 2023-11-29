From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alt+Tab Scroll Workaround doesn't work
Date: Wed, 29 Nov 2023 19:46:00 +0000
Message-ID: <220471.c1832597406@nixpkgs.nixlore.dev>
In-Reply-To: <220471@nixpkgs.nixlore.dev>
References: <220471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220471#issuecomment-1832597406
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable the extension ?

This can be done either manually, or with a dconf profile:

```nix
{
  programs.dconf.profiles = {
    "org/gnome/shell".enabled-extensions = [
      "alt-tab-scroll-workaround@lucasresck.github.io"
    ];
  };
}
```
