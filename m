From: "jerryaldrichiii" <jerryaldrichiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Sat, 12 Dec 2020 06:20:47 +0000
Message-ID: <106503.c743711583@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-743711583
X-GitHub-Login: jerryaldrichiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the following Steam launch options (Properties -> GENERAL -> SET LAUNCH OPTIONS) makes this work for me on NixOS:

```
LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/opengl-driver/lib:/run/opengl-driver-32/lib" %command%
```

Thanks @jbalme and @nyanloutre
