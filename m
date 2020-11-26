From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] webkitgtk: 2.28.4 -> 2.30.3
Date: Thu, 26 Nov 2020 01:04:12 +0000
Message-ID: <104820.c734015343@nixpkgs.nixlore.dev>
In-Reply-To: <104820@nixpkgs.nixlore.dev>
References: <104820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104820#issuecomment-734015343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: Citrix Workspace won't build without prefetching their binary.

```
***
In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
the 64-bit binaries, .tar.gz from:

https://www.citrix.com/de-de/downloads/workspace-app/linux/workspace-app-for-linux-latest.html

(if you do not find version 20.10.0.6 there, try at
https://www.citrix.com/downloads/workspace-app/

Once you have downloaded the file, please use the following command and re-run the
installation:

nix-prefetch-url file://$PWD/linuxx64-20.10.0.6.tar.gz

***
```
