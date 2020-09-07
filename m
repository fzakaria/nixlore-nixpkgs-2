From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwallpaper: remove libseccomp dependency
Date: Mon, 07 Sep 2020 23:26:37 +0000
Message-ID: <97364.c688539279@nixpkgs.nixlore.dev>
In-Reply-To: <97364@nixpkgs.nixlore.dev>
References: <97364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97364#issuecomment-688539279
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Program can at least print out help message.
```
[nix-shell:~/.cache/nixpkgs-review/pr-97364]$ xwallpaper 
usage: xwallpaper [--screen <screen>] [--daemon] [--debug] [--no-randr]
  [--trim widthxheight[+x+y]] [--output <output>] [--center <file>]
  [--focus <file>] [--maximize <file>] [--stretch <file>] [--tile <file>]
  [--zoom <file>] [--version]
```
