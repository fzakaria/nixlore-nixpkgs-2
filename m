From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-font: Fetch only the installables instead of entire blobs repo
Date: Thu, 03 Nov 2022 10:26:06 +0000
Message-ID: <199307.c1301897519@nixpkgs.nixlore.dev>
In-Reply-To: <199307@nixpkgs.nixlore.dev>
References: <199307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199307#issuecomment-1301897519
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ lib, fetchzip }:

fetchzip rec {
  pname = "go-font";
  version = "2.010";

  rev = "41969df76e82aeec85fa3821b1e24955ea993001";
  url = "https://go.googlesource.com/image/+archive/v${rev}/font/gofont/ttfs.tar.gz";

  stripRoot = false;
```

It will look better.
