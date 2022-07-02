From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyuv-1.4.0 not supported for interpreter python3.10
Date: Sat, 02 Jul 2022 12:39:41 +0000
Message-ID: <179857.c1172891948@nixpkgs.nixlore.dev>
In-Reply-To: <179857@nixpkgs.nixlore.dev>
References: <179857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179857#issuecomment-1172891948
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/saghul/pyuv/issues/273

use `python39Packages.powerline` and if you can please submit a pr changing

```
  powerline = with python3Packages; toPythonApplication powerline;
```

to

```
  # pyuv doesn't build on python3.10 https://github.com/saghul/pyuv/issues/273
  powerline = with python39Packages; toPythonApplication powerline;
```
