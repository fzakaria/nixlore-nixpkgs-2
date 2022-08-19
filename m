From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde/gear: 22.04.3 -> 22.08.0
Date: Fri, 19 Aug 2022 14:39:41 +0000
Message-ID: <187453.c1220758515@nixpkgs.nixlore.dev>
In-Reply-To: <187453@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453#issuecomment-1220758515
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pixinsight` was queued for rebuild due to the `mlt-qt5` bump, and its failure is due to it requiring a trial license and manual download:
```
       > ***
       > PixInsight is available from https://pixinsight.com/ and requires a commercial (or trial) license.
       > After a license has been obtained, PixInsight can be downloaded from the software distribution
       > (choose Linux 64bit).
       > The PixInsight tarball must be added to the nix-store, i.e. via
       >   nix-prefetch-url --type sha256 file:///path/to/PI-linux-x64-1.8.9-1-20220518-c.tar.xz
       >
       > ***
```

Other than that, it seems everything should be running fine.
