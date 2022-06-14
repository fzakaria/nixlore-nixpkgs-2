From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cssutils: 2.4.0 -> 2.4.2
Date: Tue, 14 Jun 2022 22:16:33 +0000
Message-ID: <177684.c1155764541@nixpkgs.nixlore.dev>
In-Reply-To: <177684@nixpkgs.nixlore.dev>
References: <177684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177684#issuecomment-1155764541
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages for pythons 3.10 3.9 and 3.8 built just fine. Building python 3.7 package required compilation of several deps. Thats why I did not attempt it.

```
$ nix build .#python310Packages.cssutils .#python39Packages.cssutils .#python38Packages.cssutils

$ echo $?
0
```
