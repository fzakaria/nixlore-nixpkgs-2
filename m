From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Sun, 03 Oct 2021 14:04:56 +0000
Message-ID: <139988.c932958240@nixpkgs.nixlore.dev>
In-Reply-To: <139988@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#issuecomment-932958240
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
>   nixos-install-tools

This builds fine for me ... ?

```
$ git log -1 --oneline
d4421b66754 (HEAD -> less-lesskey, jerith666/less-lesskey) less: remove use of deprecated lesskey binary format

$ nix build -f default.nix nixos-install-tools
[1 built]

$ file result
result: symbolic link to /nix/store/nk077kdmqk3a71h5qyrnqfdgicc05z9y-nixos-install-tools-21.11pre-git
```
