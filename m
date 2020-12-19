From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpd2: 1.0.0 -> 2.0.1
Date: Sat, 19 Dec 2020 21:15:32 +0000
Message-ID: <107215.c748526020@nixpkgs.nixlore.dev>
In-Reply-To: <107215@nixpkgs.nixlore.dev>
References: <107215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107215#issuecomment-748526020
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled for python < 3.6.
```
❯ nix-build -A clerk
error: python-mpd2-2.0.1 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
cc @anderspapitto
