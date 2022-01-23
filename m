From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] imlib2: 1.7.3 -> 1.7.5
Date: Sun, 23 Jan 2022 12:47:21 +0000
Message-ID: <156187.c1019478238@nixpkgs.nixlore.dev>
In-Reply-To: <156187@nixpkgs.nixlore.dev>
References: <156187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156187#issuecomment-1019478238
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/405ivvvg23fzgd37ymxjkvvg16jv9v7i-giblib-1.2.4.drv' failed with exit code 1; last 10 log lines:
  checking whether build environment is sane... yes
  checking whether to enable maintainer-specific portions of Makefiles... no
  checking if malloc debugging is wanted... no
  checking for imlib2-config... no
  checking for imlib2 - version >= 1.0.0... no
  *** The imlib2-config script installed by imlib2 could not be found
  *** If imlib2 was installed in PREFIX, make sure PREFIX/bin is in
  *** your path, or set the IMLIB2_CONFIG environment variable to the
  *** full path to imlib2-config.
  configure: error: Cannot find imlib2: Is imlib2-config in the path?
```
