From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synpatics touchpad missing with kernel 5.19
Date: Mon, 08 Aug 2022 13:41:42 +0000
Message-ID: <185623.c1208147701@nixpkgs.nixlore.dev>
In-Reply-To: <185623@nixpkgs.nixlore.dev>
References: <185623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185623#issuecomment-1208147701
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, on 5.19:

```console
$ zgrep PINCTRL_AMD /proc/config.gz
# CONFIG_PINCTRL_AMD is not set
```

Kernel rebuilding time. Haven't done that in a while...
