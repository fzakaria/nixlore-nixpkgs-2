From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slackclient: 2.5.0 -> 2.9.3, python3Packages.slack-sdk: init at 3.3.0
Date: Fri, 05 Feb 2021 13:23:47 +0000
Message-ID: <111964.c774030592@nixpkgs.nixlore.dev>
In-Reply-To: <111964@nixpkgs.nixlore.dev>
References: <111964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111964#issuecomment-774030592
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on Python 3.9 due to uvloop.

```
error: Package ‘python3.9-uvloop-0.14.0’ in /home/hexa/git/nixos/master/pkgs/development/python-modules/uvloop/default.nix:71 is marked as broken, refusing to evaluate.
```
