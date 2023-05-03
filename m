From: "mokrinsky" <mokrinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 5.0.2 -> 5.0.3
Date: Wed, 03 May 2023 16:08:00 +0000
Message-ID: <225475.c1533317312@nixpkgs.nixlore.dev>
In-Reply-To: <225475@nixpkgs.nixlore.dev>
References: <225475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225475#issuecomment-1533317312
X-GitHub-Login: mokrinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpick 
```sh
$ sha256sum yabai-v5.0.4.tar.gz
c7dcb6a179d4815d1ada3b66c30f5301d9dd2befd986d8ee9744b39a011994a2  yabai-v5.0.4.tar.gz
$ nix hash to-base64 --type sha256 "c7dcb6a179d4815d1ada3b66c30f5301d9dd2befd986d8ee9744b39a011994a2"
x9y2oXnUgV0a2jtmww9TAdndK+/Zhtjul0SzmgEZlKI=
```
then add `sha256-` prefix to this one and it will work.

(also, since I already calculated checksum for archive installation... checksum for github one is `sha256-TCY0EvP0+2+U1k9kYIi8jMt4mj3ZRaQPsb1wtU3Z2U4=`)
