From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Tue, 29 Dec 2020 21:11:26 +0000
Message-ID: <93199.c752242278@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-752242278
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus sure. It is nearly the same as you do manually, with the difference that i do `exec sway` and so replace the shell, if i understand correctly.

```nix
{
environment.interactiveShellInit = ''
    if test `tty` = /dev/tty1; then
       exec sway
    fi
  '';
}
```
