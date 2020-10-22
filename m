From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Thu, 22 Oct 2020 21:25:36 +0000
Message-ID: <101281.c714771258@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-714771258
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be an upstream problem with `xow`, have you tried using it on a non NixOS system?

I also maintain `xpadneo` (a kernel driver for Xbox controllers) and I don't have this problem with Steam. Maybe try to test if there's still a problem on your system with xpadneo?
```nix
{
  hardware.xpadneo.enable = true;
}
```
