From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencryptoki: 3.8.2 -> 3.19.0
Date: Fri, 10 Feb 2023 23:06:45 +0000
Message-ID: <215543.c1426465310@nixpkgs.nixlore.dev>
In-Reply-To: <215543@nixpkgs.nixlore.dev>
References: <215543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215543#issuecomment-1426465310
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
/nix/store/lljkbrqh1nkayprky3lrigj0fbxj35rv-coreutils-9.1/bin/install: invalid group 'pkcs11'
/nix/store/lljkbrqh1nkayprky3lrigj0fbxj35rv-coreutils-9.1/bin/mkdir -p /etc/ld.so.conf.d
/nix/store/lljkbrqh1nkayprky3lrigj0fbxj35rv-coreutils-9.1/bin/mkdir: cannot create directory '/etc/ld.so.conf.d': Permission denied
```
