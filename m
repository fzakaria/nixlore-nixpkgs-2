From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Mon, 09 Jan 2023 10:04:29 +0000
Message-ID: <200864.c1375366768@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1375366768
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Care to post more details about the environment? Which commit are you building? Version of nixpkgs? Version of nix?

I'm trying on something that is about latest master (d544b50ed3a98bb77288fbe227c5e1f66394f756) , it's PHP 8.1.14.

This builds fine:
```
nix-build -A php81.extensions.fileinfo
```

As does:
```
nix-build -A php81
```

Machine info:
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 23.05 (Stoat), 23.05.git.677ed08a509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/etc/nixos/nix/nixos-unstable`
```
