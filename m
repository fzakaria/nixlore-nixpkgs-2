From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 14:18:15 +0000
Message-ID: <237199.c1586182194@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1586182194
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidental closure size savings:

```
$ du -sh /nix/store/81gp3akl0h55r9fs62jvnnbaim1rz8r7-mupdf-1.22.1-bin
175M    /nix/store/81gp3akl0h55r9fs62jvnnbaim1rz8r7-mupdf-1.22.1-bin

$ du -sh /nix/store/r45wsh1i07cwqha28nhd70vdd1m1bind-mupdf-1.22.1-bin
848K    /nix/store/r45wsh1i07cwqha28nhd70vdd1m1bind-mupdf-1.22.1-bin
```
