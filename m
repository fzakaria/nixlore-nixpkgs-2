From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Sat, 05 Nov 2022 23:38:18 +0000
Message-ID: <199777.c1304666532@nixpkgs.nixlore.dev>
In-Reply-To: <199777@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#issuecomment-1304666532
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't even look too bad...

on a random project of mine, where I enabled `ifwifi`

## before

```console
❯ dust ./result/iso
1021M   ┌── bootstrap-hive-from-queen-22.05pre-git-x86_64-linux.isonixos.iso│███████████████ │ 100%
1021M ┌─┴ iso  
```

## after

```console
❯ dust ./result/iso
1022M   ┌── bootstrap-hive-from-queen-22.05pre-git-x86_64-linux.isonixos.iso│███████████████ │ 100%
1022M ┌─┴ iso     
```
