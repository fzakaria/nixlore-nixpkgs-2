From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rare fails at runtime
Date: Fri, 04 Nov 2022 18:10:20 +0000
Message-ID: <199544.c1303965613@nixpkgs.nixlore.dev>
In-Reply-To: <199544@nixpkgs.nixlore.dev>
References: <199544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199544#issuecomment-1303965613
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a bisect led to this faulty commit:
```
e82d8ad758a651ead3495e37e1ced2c4389f46c6 is the first bad commit
commit e82d8ad758a651ead3495e37e1ced2c4389f46c6
Author: R. Ryantm <ryantm-bot@ryantm.com>
Date:   Wed Oct 26 19:56:44 2022 +0000

    legendary-gl: 0.20.29 -> 0.20.30

 pkgs/games/legendary-gl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
