From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: include zstd as buildInput to support Zstd-compressed archives
Date: Mon, 21 Nov 2022 15:58:26 +0000
Message-ID: <202200.c1322280172@nixpkgs.nixlore.dev>
In-Reply-To: <202200@nixpkgs.nixlore.dev>
References: <202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202200#issuecomment-1322280172
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, programs `dar` writes that it already supports zstd format:
```
dar --version | grep zstd
zstd compression (libzstd)   : YES
```
It is likely that the library is pulled through other dependencies. But it is better to add a direct dependencies.
