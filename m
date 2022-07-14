From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix build on darwin
Date: Thu, 14 Jul 2022 19:56:58 +0000
Message-ID: <181353.c1184841840@nixpkgs.nixlore.dev>
In-Reply-To: <181353@nixpkgs.nixlore.dev>
References: <181353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181353#issuecomment-1184841840
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181353` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- enum4linux
- enum4linux-ng
- php80Extensions.smbclient
- php81Extensions.smbclient
- python310Packages.pysmbc
- python39Packages.pysmbc
- samba
- samba4Full

  5 packages failed to build:

- acme-client
- inputplug
- kamid
- netcat-openbsd
- rosie

  6 packages built:

- csmith
- libbsd
- opendkim
- rcon
- rs
- stress-ng
