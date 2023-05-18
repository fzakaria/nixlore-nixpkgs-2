From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upterm bin not found
Date: Thu, 18 May 2023 22:43:58 +0000
Message-ID: <232588.c1553750079@nixpkgs.nixlore.dev>
In-Reply-To: <232588@nixpkgs.nixlore.dev>
References: <232588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232588#issuecomment-1553750079
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it help if you add `upterm` to your `systemPackages`? i.e.

yes, it works

```
➜  ~ upterm
Upterm is an open-source solution for sharing terminal sessions instantly with the public internet over secure tunnels.

Usage:
  upterm [command]

Examples:
  # Host a terminal session that runs $SHELL with
  # client's input/output attaching to the host's
  $ upterm host
```

I think by just enable the service, the package will be automatically downloaded. such as mysql, jupyter, colord, fstrim, and other packages that can be used immediately by enabling the service.
