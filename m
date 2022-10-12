From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal broken on darwin
Date: Wed, 12 Oct 2022 20:38:22 +0000
Message-ID: <107463.c1276711670@nixpkgs.nixlore.dev>
In-Reply-To: <107463@nixpkgs.nixlore.dev>
References: <107463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107463#issuecomment-1276711670
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually suffices to put `GETTEXT_DIR = "${gettext}/lib";` for fractal to build on Darwin:

```
$ result/bin/fractal -V    
fractal 4.4.0
```

~However, it's still kind of broken: the interface won't show up.~
