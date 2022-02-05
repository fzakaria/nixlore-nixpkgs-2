From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Why is `-lncurses` added to `LIBS` in `python3-config`?
Date: Sat, 05 Feb 2022 20:37:15 +0000
Message-ID: <158256.c1030694918@nixpkgs.nixlore.dev>
In-Reply-To: <158256@nixpkgs.nixlore.dev>
References: <158256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158256#issuecomment-1030694918
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce, at least on Debian 10:

```
# nix-shell -I nixpkgs=channel:nixpkgs-unstable -p python3 --pure --run 'python3-config --libs'
 -lpthread -ldl -lcrypt -lncurses -lutil -lm -lm 
```
