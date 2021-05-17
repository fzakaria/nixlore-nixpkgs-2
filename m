From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Mon, 17 May 2021 21:15:20 +0000
Message-ID: <119657.c842644535@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-842644535
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this result while following your [instructions](https://github.com/syncom/custom_nixos_iso/blob/1bde90f9e1fd6b8e075853a04f9f2425dfa5d513/README.md) on NixOS (using commit from this pull request of course):
```bash
$ readlink -f result
/nix/store/zpiscj1x68asg55zc9gbl2x5kz4hrg9a-nixos-21.05pre-git-x86_64-linux.iso
$ sha256sum result/iso/nixos-21.05pre-git-x86_64-linux.iso
7e93e48bd76b79db047c8d4ae376efdb83d1cfc38a17bd7ea5c7b7f6ce40be56  result/iso/nixos-21.05pre-git-x86_64-linux.iso
```
