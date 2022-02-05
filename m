From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Why is `-lncurses` added to `LIBS` in `python3-config`?
Date: Sat, 05 Feb 2022 21:00:32 +0000
Message-ID: <158256.c1030698064@nixpkgs.nixlore.dev>
In-Reply-To: <158256@nixpkgs.nixlore.dev>
References: <158256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158256#issuecomment-1030698064
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, if what I wrote was misleading. I didn't mean Nix on Debian, but plain Debian:

```console
$ sudo apt install python3-dev
$ python3-config --libs
 -lcrypt -lpthread -ldl  -lutil -lm -lm 
```

(added to the initial comment to avoid future confusion)
