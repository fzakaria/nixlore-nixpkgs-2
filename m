From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 19:26:38 +0000
Message-ID: <101473.c715537379@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715537379
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj with a command like this:

```
$ cat foo.nix
{ vm = {}; }
$ nixos-build-vms -I nixpkgs=`pwd` foo.nix
```

@andir not sure if I'm missing something, but using `driverInteractive` doesn't open a QEMU window.
