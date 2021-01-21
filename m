From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some configuration options for gnome not working
Date: Thu, 21 Jan 2021 12:00:14 +0000
Message-ID: <110310.c764595661@nixpkgs.nixlore.dev>
In-Reply-To: <110310@nixpkgs.nixlore.dev>
References: <110310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110310#issuecomment-764595661
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have enabled it, sorry didn't post the snippet.
```nix
    xserver = {
      enable = true;
      layout = "us"; # keyboard layout
      desktopManager = {
        gnome3.enable = true;
        xterm.enable = false;
      };
    } 
```
