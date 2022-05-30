From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformers: fix pytorch reference
Date: Mon, 30 May 2022 07:13:03 +0000
Message-ID: <175438.c1140785691@nixpkgs.nixlore.dev>
In-Reply-To: <175438@nixpkgs.nixlore.dev>
References: <175438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175438#issuecomment-1140785691
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/175438

$ /nix/store/q3zmh3is1hxpvnw0w8bm1wvis6q8aijv-nix-2.6.1/bin/nix-shell /home/jon/.cache/nixpkgs-review/pr-175438/shell.nix
these 3 paths will be fetched (0.45 MiB download, 2.58 MiB unpacked):
  /nix/store/d4dlj29hjpz8skfsvyyrrcrv0sw2l3wz-bash-interactive-5.1-p16-info
  /nix/store/nq5ab1d4yf0njq9kz6dyybni4fd3b3jz-bash-interactive-5.1-p16-doc
  /nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev
copying path '/nix/store/nq5ab1d4yf0njq9kz6dyybni4fd3b3jz-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/d4dlj29hjpz8skfsvyyrrcrv0sw2l3wz-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
gpg-connect-agent: connection to the agent is in restricted mode

[nix-shell:~/.cache/nixpkgs-review/pr-175438]$
```
